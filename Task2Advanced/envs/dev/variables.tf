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
  type    = string
  default = "future20-dev-vm"
}

variable "zone" {
  type    = string
  default = "ru-central1-a"
}

variable "cores" {
  type    = number
  default = 2
}

variable "memory" {
  type    = number
  default = 4
}

variable "boot_image_id" {
  type = string
}

variable "subnet_id" {
  type = string
}

variable "ssh_key_path" {
  type    = string
  default = "~/.ssh/id_rsa.pub"
}

variable "nat" {
  type    = bool
  default = true
}

variable "labels" {
  type    = map(string)
  default = { env = "dev" }
}
