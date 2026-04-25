resource "vkcs_networking_secgroup" "this" {
  name = var.name
}

resource "vkcs_networking_secgroup_rule" "ingress_tcp" {
  security_group_id = vkcs_networking_secgroup.this.id
  direction         = "ingress"
  protocol          = "tcp"
  port_range_min    = var.tcp_port
  port_range_max    = var.tcp_port
  remote_ip_prefix  = var.remote_cidr
}

