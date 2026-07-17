yc_cloud_id  = "b1g0000000000000000stg"
yc_folder_id = "b1g1111111111111111stg"

name            = "future20-stage-vm"
zone            = "ru-central1-a"
cores           = 4
memory          = 8
core_fraction   = 50
boot_disk_size  = 40
boot_image_id   = "fd8vhrrhs1sf9dot13ov"
extra_disk_size = 50
extra_disk_type = "network-ssd"
subnet_id       = "e9b0000000000000000stg"
ssh_key_path    = "~/.ssh/id_rsa.pub"
nat             = false

labels = {
  env    = "stage"
  domain = "shared"
}
