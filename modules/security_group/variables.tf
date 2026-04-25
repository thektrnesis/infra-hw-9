variable "name" {
  type = string
}

variable "tcp_port" {
  type = number
  validation {
    condition     = var.tcp_port >= 1 && var.tcp_port <= 65535
    error_message = "tcp_port must be between 1 and 65535."
  }
}

variable "remote_cidr" {
  type    = string
  default = "0.0.0.0/0"
}
