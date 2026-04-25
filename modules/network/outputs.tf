output "network_id" {
  value = vkcs_networking_network.this.id
}

output "subnet_id" {
  value = vkcs_networking_subnet.this.id
}

output "network_name" {
  value = vkcs_networking_network.this.name
}

output "subnet_name" {
  value = vkcs_networking_subnet.this.name
}

output "subnet_cidr" {
  value = vkcs_networking_subnet.this.cidr
}
