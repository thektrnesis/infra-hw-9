resource "vkcs_networking_network" "this" {
  name           = "${var.name_prefix}-net"
  admin_state_up = true
}

resource "vkcs_networking_subnet" "this" {
  name            = "${var.name_prefix}-subnet"
  network_id      = vkcs_networking_network.this.id
  cidr            = var.subnet_cidr
  dns_nameservers = var.dns_nameservers
}
