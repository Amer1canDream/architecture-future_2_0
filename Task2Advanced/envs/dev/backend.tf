# Backend настраивается частично (partial configuration): значения bucket/key/
# access_key/secret_key передаются на этапе `terraform init -backend-config=...`,
# чтобы не хранить их в коде и не плодить разные backend.tf под каждое окружение.
terraform {
  backend "s3" {
    endpoint                    = "storage.yandexcloud.net"
    region                      = "ru-central1"
    skip_region_validation      = true
    skip_credentials_validation = true
    skip_requesting_account_id  = true
    skip_s3_checksum            = true
  }
}
