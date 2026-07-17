output "instance_id" {
  description = "ID созданной ВМ"
  value       = yandex_compute_instance.this.id
}

output "instance_name" {
  description = "Имя ВМ"
  value       = yandex_compute_instance.this.name
}

output "internal_ip" {
  description = "Внутренний IP-адрес ВМ"
  value       = yandex_compute_instance.this.network_interface[0].ip_address
}

output "external_ip" {
  description = "Публичный IP-адрес ВМ (если nat = true)"
  value       = try(yandex_compute_instance.this.network_interface[0].nat_ip_address, null)
}

output "extra_disk_id" {
  description = "ID дополнительного диска (если создавался)"
  value       = try(yandex_compute_disk.extra[0].id, null)
}
