locals {
  s3_remote = {
    bucket    = "hw-bucket"
    region    = "ru-msk"
    endpoints = { s3 = "https://hb.ru-msk.vkcloud-storage.ru" }

    skip_credentials_validation = true
    skip_requesting_account_id  = true
    skip_metadata_api_check     = true
    skip_region_validation      = true

    encrypt      = true
    use_lockfile = true
  }
}

data "terraform_remote_state" "core" {
  backend = "s3"
  config  = merge(local.s3_remote, { key = "states/core/terraform.tfstate" })
}
