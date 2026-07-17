variable "name" {
  description = "Имя ВМ (используется как основа для имени инстанса и диска)"
  type        = string
}

variable "zone" {
  description = "Зона доступности Yandex Cloud"
  type        = string
  default     = "ru-central1-a"
}

variable "cores" {
  description = "Количество vCPU"
  type        = number
}

variable "memory" {
  description = "Объём RAM в гигабайтах"
  type        = number
}

variable "core_fraction" {
  description = "Гарантированная доля vCPU, % (5/20/50/100)"
  type        = number
  default     = 100
}

variable "boot_disk_type" {
  description = "Тип загрузочного диска"
  type        = string
  default     = "network-ssd"
}

variable "boot_disk_size" {
  description = "Размер загрузочного диска, ГБ"
  type        = number
  default     = 20
}

variable "boot_image_id" {
  description = "ID образа для загрузочного диска"
  type        = string
}

variable "extra_disk_size" {
  description = "Размер подключаемого дополнительного диска, ГБ. 0 — не создавать диск"
  type        = number
  default     = 0
}

variable "extra_disk_type" {
  description = "Тип дополнительного диска"
  type        = string
  default     = "network-hdd"
}

variable "subnet_id" {
  description = "ID подсети, к которой подключается ВМ"
  type        = string
}

variable "ssh_key_path" {
  description = "Путь до публичного SSH-ключа, который будет прокинут в metadata ВМ"
  type        = string
}

variable "ssh_user" {
  description = "Имя пользователя для SSH-доступа"
  type        = string
  default     = "ubuntu"
}

variable "platform_id" {
  description = "Платформа Yandex Compute (влияет на доступные vCPU/RAM комбинации)"
  type        = string
  default     = "standard-v3"
}

variable "labels" {
  description = "Произвольные лейблы для ресурсов (окружение, домен и т.д.)"
  type        = map(string)
  default     = {}
}

variable "nat" {
  description = "Выдавать ли ВМ публичный IP (NAT)"
  type        = bool
  default     = false
}
