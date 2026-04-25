resource "vkcs_networking_router_interface" "this" {
  router_id = var.router_id
  subnet_id = var.subnet_id
}
