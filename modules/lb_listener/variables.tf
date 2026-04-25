variable "loadbalancer_id" {
  type = string
}

variable "name_prefix" {
  type = string
}

variable "protocol_port" {
  type = number
  validation {
    condition     = var.protocol_port >= 1 && var.protocol_port <= 65535
    error_message = "protocol_port must be between 1 and 65535."
  }
}

variable "member_subnet_id" {
  type = string
}

variable "member_addresses" {
  type    = list(string)
  default = []
}

variable "health_url_path" {
  type    = string
  default = "/"
}
