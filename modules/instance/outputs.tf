output "private_ipv4" {
  value = vkcs_networking_port.this.all_fixed_ips[0]
}

output "instance_id" {
  value = vkcs_compute_instance.this.id
}

output "port_id" {
  value = vkcs_networking_port.this.id
}
