yc_cloud_id  = "b1g0000000000000000dev"
yc_folder_id = "b1g1111111111111111dev"

name           = "future20-dev-vm"
zone           = "ru-central1-a"
cores          = 2
memory         = 4
core_fraction  = 20
boot_disk_size = 20
boot_image_id  = "fd8vhrrhs1sf9dot13ov" # Ubuntu 22.04 LTS
extra_disk_size = 0
subnet_id      = "e9b0000000000000000dev"
ssh_key_path   = "~/.ssh/id_rsa.pub"
nat            = true

labels = {
  env    = "dev"
  domain = "shared"
}
