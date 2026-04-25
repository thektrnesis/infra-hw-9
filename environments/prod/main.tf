terraform {
  required_version = ">= 1.10.0"

  backend "s3" {
    bucket    = "hw-bucket"
    key       = "states/prod/terraform.tfstate"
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
