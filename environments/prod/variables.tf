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

variable "prod_subnet_cidr" {
  type    = string
  default = "10.10.0.0/24"
}

variable "app_listener_port" {
  type    = number
  default = 80
}

variable "stand_name" {
  type    = string
  default = "prod"
}

variable "image_name" {
  type = string
}

variable "flavor_name" {
  type    = string
  default = "STD2-1-1"
}

variable "availability_zone" {
  type    = string
  default = "GZ1"
}

variable "volume_type" {
  type    = string
  default = "ceph-ssd"
}

variable "disk_size" {
  type    = number
  default = 10
}

variable "ssh_public_key" {
  type = string
  validation {
    condition = length(trimspace(var.ssh_public_key)) >= 40 && can(regex(
      "^(ssh-(rsa|ed25519|dss)|ecdsa-sha2-nistp(256|384|521)|sk-ssh-ed25519@openssh\\.com)\\s+\\S+",
      trimspace(var.ssh_public_key)
    ))
    error_message = "ssh_public_key must be one line from a .pub file, e.g. ~/.ssh/id_ed25519.pub"
  }
}
