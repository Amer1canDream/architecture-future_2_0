variable "yc_token" {
  type      = string
  sensitive = true
}

variable "yc_cloud_id" {
  type = string
}

variable "yc_folder_id" {
  type = string
}

variable "name" {
  type = string
}

variable "zone" {
  type    = string
  default = "ru-central1-a"
}

variable "cores" {
  type = number
}

variable "memory" {
  type = number
}

variable "core_fraction" {
  type    = number
  default = 100
}

variable "boot_disk_type" {
  type    = string
  default = "network-ssd"
}

variable "boot_disk_size" {
  type    = number
  default = 20
}

variable "boot_image_id" {
  type = string
}

variable "extra_disk_size" {
  type    = number
  default = 0
}

variable "extra_disk_type" {
  type    = string
  default = "network-hdd"
}

variable "subnet_id" {
  type = string
}

variable "ssh_key_path" {
  type = string
}

variable "ssh_user" {
  type    = string
  default = "ubuntu"
}

variable "nat" {
  type    = bool
  default = false
}

variable "labels" {
  type    = map(string)
  default = {}
}
