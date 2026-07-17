terraform {
  required_version = ">= 1.5.0"
  required_providers {
    yandex = {
      source  = "yandex-cloud/yandex"
      version = ">= 0.100"
    }
  }
}

provider "yandex" {
  token     = var.yc_token
  cloud_id  = var.yc_cloud_id
  folder_id = var.yc_folder_id
  zone      = var.zone
}

module "vm" {
  source = "../../../Task1Advanced/modules/vm"

  name            = var.name
  zone            = var.zone
  cores           = var.cores
  memory          = var.memory
  boot_image_id   = var.boot_image_id
  subnet_id       = var.subnet_id
  ssh_key_path    = var.ssh_key_path
  nat             = var.nat
  labels          = var.labels
}
