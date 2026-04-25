variable "vkcs_username" {
  type = string
}

variable "vkcs_password" {
  type      = string
  sensitive = true
}

variable "vkcs_project_id" {
  type      = string
  sensitive = true
}

variable "vkcs_region" {
  type    = string
  default = "RegionOne"
}

variable "vkcs_auth_url" {
  type = string
}

variable "subnet_cidr" {
  type = string
  validation {
    condition     = can(cidrhost(var.subnet_cidr, 0))
    error_message = "subnet_cidr must be a valid IPv4 CIDR."
  }
}
