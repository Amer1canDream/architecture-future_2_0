resource "yandex_compute_disk" "extra" {
  count = var.extra_disk_size > 0 ? 1 : 0

  name = "${var.name}-extra-disk"
  zone = var.zone
  size = var.extra_disk_size
  type = var.extra_disk_type

  labels = var.labels
}

resource "yandex_compute_instance" "this" {
  name        = var.name
  zone        = var.zone
  platform_id = var.platform_id
  labels      = var.labels

  resources {
    cores         = var.cores
    memory        = var.memory
    core_fraction = var.core_fraction
  }

  boot_disk {
    initialize_params {
      image_id = var.boot_image_id
      type     = var.boot_disk_type
      size     = var.boot_disk_size
    }
  }

  dynamic "secondary_disk" {
    for_each = var.extra_disk_size > 0 ? [1] : []
    content {
      disk_id = yandex_compute_disk.extra[0].id
    }
  }

  network_interface {
    subnet_id = var.subnet_id
    nat       = var.nat
  }

  metadata = {
    ssh-keys = "${var.ssh_user}:${file(var.ssh_key_path)}"
  }
}
