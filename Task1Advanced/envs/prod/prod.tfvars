yc_cloud_id  = "b1g0000000000000000prd"
yc_folder_id = "b1g1111111111111111prd"

name            = "future20-prod-vm"
zone            = "ru-central1-a"
cores           = 8
memory          = 16
core_fraction   = 100
boot_disk_size  = 50
boot_image_id   = "fd8vhrrhs1sf9dot13ov"
extra_disk_size = 200
extra_disk_type = "network-ssd"
subnet_id       = "e9b0000000000000000prd"
ssh_key_path    = "~/.ssh/id_rsa.pub"
nat             = false

labels = {
  env    = "prod"
  domain = "shared"
}
