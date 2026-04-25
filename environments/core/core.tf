data "vkcs_networking_network" "external" {
  name = var.external_network_name
}

resource "vkcs_networking_router" "this" {
  name                = var.router_name
  admin_state_up      = true
  external_network_id = data.vkcs_networking_network.external.id
}

module "lb_vip_network" {
  source          = "../../modules/network"
  name_prefix     = "core-lb-vip"
  subnet_cidr     = var.lb_vip_subnet_cidr
  dns_nameservers = var.dns_nameservers
}

module "lb_vip_router_interface" {
  source    = "../../modules/router_interface"
  router_id = vkcs_networking_router.this.id
  subnet_id = module.lb_vip_network.subnet_id
}

resource "vkcs_lb_loadbalancer" "shared" {
  name              = var.loadbalancer_name
  vip_subnet_id     = module.lb_vip_network.subnet_id
  availability_zone = var.availability_zone
}

resource "vkcs_networking_floatingip" "public" {
  pool    = var.external_network_name
  port_id = vkcs_lb_loadbalancer.shared.vip_port_id
}
