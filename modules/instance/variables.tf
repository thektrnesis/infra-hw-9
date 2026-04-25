variable "name" {
  type = string
}

variable "network_id" {
  type = string
}

variable "subnet_id" {
  type = string
}

variable "security_group_ids" {
  type = list(string)
}

variable "image_id" {
  type = string
}

variable "flavor_id" {
  type = string
}

variable "availability_zone" {
  type = string
}

variable "volume_type" {
  type = string
}

variable "volume_size" {
  type = number
}

variable "user_data" {
  type    = string
  default = ""
}

variable "key_pair_name" {
  type    = string
  default = ""
}
