# Task2Advanced — remote state + CI/CD (GitHub Actions)

Разворачивает то же самое окружение `dev` из Task1, но с двумя добавлениями:
удалённое хранение state в Yandex Object Storage (S3-совместимо) и pipeline
на GitHub Actions.

## Backend

`backend.tf` объявляет backend "s3", но без bucket/ключей — это называется
partial configuration. Реальные значения передаются файлом
`backend-dev.hcl` + секретами при `terraform init`:

```bash
terraform init \
  -backend-config="backend-dev.hcl" \
  -backend-config="access_key=$YC_S3_ACCESS_KEY" \
  -backend-config="secret_key=$YC_S3_SECRET_KEY"
```

Так ключи доступа не попадают в git, а bucket/key/region — обычные данные,
их можно коммитить. Для stage/prod заводится свой `backend-<env>.hcl` с
отдельным `key` в бакете — состояния окружений физически изолированы друг
от друга внутри одного bucket.

Почему не local state: при нескольких людях/пайплайнах, работающих с одной
инфраструктурой, локальный `.tfstate` — гарантированный конфликт и риск
потерять состояние. S3-backend даёт locking (через DynamoDB-совместимый
механизм или условную запись) и единый источник правды для CI и людей.

## Pipeline (`.github/workflows/terraform.yml`)

Два джоба:

1. **plan** — на каждый PR и push в `main`: `init → validate → plan`,
   план сохраняется как artifact (а не применяется сразу).
2. **apply** — запускается только на push в `main` и обёрнут в GitHub
   environment `dev-approval` с обязательным reviewer'ом (настраивается в
   Settings → Environments в самом репозитории) — то есть apply не выполнится,
   пока человек не нажмёт "Approve". Apply переиспользует ровно тот план,
   что был провалидирован на шаге plan (никакого "plan одно, apply другое").

## Безопасность и изоляция

- Токены (`YC_TOKEN`, `YC_S3_ACCESS_KEY`, `YC_S3_SECRET_KEY`) хранятся только
  в GitHub Secrets, в код не попадают.
- `apply` — отдельный job с environment protection rule, а не просто "кнопка
  в том же job" — это разносит права: кто угодно может открыть PR и увидеть
  план, но применить его может только тот, у кого есть доступ к approval
  окружения `dev-approval`.
- `concurrency` группа не даёт двум pipeline одновременно писать в один state.
- Для prod рекомендуется завести отдельный workflow с отдельным
  environment (`prod-approval`) и более узким списком approver'ов.

## Как запустить локально (без CI)

```bash
cd envs/dev
terraform init -backend-config=backend-dev.hcl \
  -backend-config="access_key=$YC_S3_ACCESS_KEY" \
  -backend-config="secret_key=$YC_S3_SECRET_KEY"
terraform plan  -var-file=dev.tfvars
terraform apply -var-file=dev.tfvars
```
