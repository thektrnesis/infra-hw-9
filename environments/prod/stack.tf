module "network" {
  source      = "../../modules/network"
  name_prefix = "prod"
  subnet_cidr = var.prod_subnet_cidr
}

module "router_uplink" {
  source    = "../../modules/router_interface"
  router_id = data.terraform_remote_state.core.outputs.router_id
  subnet_id = module.network.subnet_id
}

module "app_security_group" {
  source   = "../../modules/security_group"
  name     = "prod-app"
  tcp_port = var.app_listener_port
}
