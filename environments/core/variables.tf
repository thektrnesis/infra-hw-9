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

variable "external_network_name" {
  type    = string
  default = "internet"
}

variable "router_name" {
  type    = string
  default = "hw12-core-router"
}

variable "lb_vip_subnet_cidr" {
  type    = string
  default = "10.255.0.0/24"
}

variable "dns_nameservers" {
  type    = list(string)
  default = ["8.8.8.8", "8.8.4.4"]
}

variable "loadbalancer_name" {
  type    = string
  default = "hw12-shared-lb"
}

variable "availability_zone" {
  type    = string
  default = "GZ1"
}
