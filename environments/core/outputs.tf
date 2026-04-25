output "loadbalancer_id" {
  value = vkcs_lb_loadbalancer.shared.id
}

output "router_id" {
  value = vkcs_networking_router.this.id
}

output "floating_ip_address" {
  value = vkcs_networking_floatingip.public.address
}

output "external_network_id" {
  value = data.vkcs_networking_network.external.id
}

output "vip_subnet_id" {
  value = module.lb_vip_network.subnet_id
}
