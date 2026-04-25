output "subnet_id" {
  value = module.network.subnet_id
}

output "network_id" {
  value = module.network.network_id
}

output "core_floating_ip" {
  value = data.terraform_remote_state.core.outputs.floating_ip_address
}

output "app_security_group_id" {
  value = module.app_security_group.id
}

output "front_private_ips" {
  value = module.front[*].private_ipv4
}

output "backend_private_ips" {
  value = module.backend[*].private_ipv4
}
