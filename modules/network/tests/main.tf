terraform {
  required_version = ">= 1.10.0"

  required_providers {
    vkcs = {
      source  = "vk-cs/vkcs"
      version = "< 1.0.0"
    }
  }
}

provider "vkcs" {
  username   = var.vkcs_username
  password   = var.vkcs_password
  project_id = var.vkcs_project_id
  region     = var.vkcs_region
  auth_url   = var.vkcs_auth_url
}

module "network" {
  source      = "./.."
  name_prefix = "test"
  subnet_cidr = var.subnet_cidr
}
