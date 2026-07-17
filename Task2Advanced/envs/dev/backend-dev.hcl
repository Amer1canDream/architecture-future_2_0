bucket     = "future20-tfstate"
key        = "dev/vm/terraform.tfstate"
access_key = "" # передаётся через -backend-config="access_key=$YC_S3_ACCESS_KEY" в CI
secret_key = "" # передаётся через -backend-config="secret_key=$YC_S3_SECRET_KEY" в CI
