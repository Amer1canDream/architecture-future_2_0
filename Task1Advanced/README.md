# Task1Advanced — переиспользуемый Terraform-модуль VM

Модуль `modules/vm` разворачивает одну ВМ в Yandex Cloud вместе с опциональным
подключаемым диском. Модуль не содержит захардкоженных значений — все параметры
окружения приходят через переменные, поэтому один и тот же код используется
и для dev, и для stage, и для prod.

## Структура

```
Task1Advanced/
├── modules/vm/          # сам модуль
│   ├── main.tf          # yandex_compute_instance + yandex_compute_disk
│   ├── variables.tf     # входные параметры
│   ├── outputs.tf       # id/ip/имя ВМ, id доп. диска
│   └── versions.tf      # требования к провайдеру
└── envs/
    ├── dev/
    ├── stage/
    └── prod/
```

Каждое окружение — это отдельный root-модуль, который подключает `modules/vm`
через `source = "../../modules/vm"` и передаёт свой набор значений из `.tfvars`.

## Параметры модуля

| Переменная        | Обязательна | Описание                                             |
|-------------------|:-----------:|-------------------------------------------------------|
| `name`            | да | Имя ВМ                                                 |
| `zone`            | нет | Зона доступности (по умолчанию `ru-central1-a`)       |
| `cores`           | да | Количество vCPU                                        |
| `memory`          | да | Объём RAM, ГБ                                          |
| `core_fraction`   | нет | Гарантированная доля vCPU, % (5/20/50/100)            |
| `boot_disk_type`  | нет | Тип загрузочного диска                                |
| `boot_disk_size`  | нет | Размер загрузочного диска, ГБ                         |
| `boot_image_id`   | да | ID образа ОС                                           |
| `extra_disk_size` | нет | Размер доп. диска, ГБ (0 — диск не создаётся)         |
| `extra_disk_type` | нет | Тип доп. диска                                        |
| `subnet_id`       | да | ID подсети                                             |
| `ssh_key_path`    | да | Путь до публичного SSH-ключа                          |
| `ssh_user`        | нет | Пользователь для SSH (по умолчанию `ubuntu`)          |
| `nat`             | нет | Выдавать ли публичный IP                              |
| `labels`          | нет | Произвольные лейблы (env, domain и т.д.)              |

## Выходные значения

`instance_id`, `instance_name`, `internal_ip`, `external_ip`, `extra_disk_id`.

## Как запустить окружение

```bash
cd envs/dev
terraform init
terraform plan  -var-file=dev.tfvars
terraform apply -var-file=dev.tfvars
```

Для `stage`/`prod` — то же самое из соответствующей папки со своим `.tfvars`.
`yc_token` не хранится в `.tfvars` — его передают через переменную окружения
`TF_VAR_yc_token` или через CI/CD-секреты (см. Task2Advanced).

## Чем отличаются окружения

- **dev** — минимальная конфигурация (2 vCPU / 4 ГБ, `core_fraction = 20`),
  публичный IP для удобства отладки, без доп. диска.
- **stage** — конфигурация ближе к прод (4 vCPU / 8 ГБ), приватная сеть,
  доп. диск 50 ГБ для тестовых данных.
- **prod** — полноценные ресурсы (8 vCPU / 16 ГБ, `core_fraction = 100`),
  без публичного IP, доп. диск 200 ГБ `network-ssd`.

Значения `boot_image_id`, `subnet_id`, `yc_cloud_id`, `yc_folder_id` в
`.tfvars` — плейсхолдеры и должны быть заменены на реальные ID перед `apply`.
