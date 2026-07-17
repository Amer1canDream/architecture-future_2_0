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
  source = "../../modules/vm"

  name            = var.name
  zone            = var.zone
  cores           = var.cores
  memory          = var.memory
  core_fraction   = var.core_fraction
  boot_disk_type  = var.boot_disk_type
  boot_disk_size  = var.boot_disk_size
  boot_image_id   = var.boot_image_id
  extra_disk_size = var.extra_disk_size
  extra_disk_type = var.extra_disk_type
  subnet_id       = var.subnet_id
  ssh_key_path    = var.ssh_key_path
  ssh_user        = var.ssh_user
  nat             = var.nat
  labels          = var.labels
}
