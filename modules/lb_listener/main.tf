resource "vkcs_lb_listener" "this" {
  name            = "${var.name_prefix}-lsn"
  loadbalancer_id = var.loadbalancer_id
  protocol        = "HTTP"
  protocol_port   = var.protocol_port
}

resource "vkcs_lb_pool" "this" {
  name        = "${var.name_prefix}-pool"
  listener_id = vkcs_lb_listener.this.id
  protocol    = "HTTP"
  lb_method   = "ROUND_ROBIN"
}

resource "vkcs_lb_member" "this" {
  count         = length(var.member_addresses)
  name          = "${var.name_prefix}-m-${count.index}"
  pool_id       = vkcs_lb_pool.this.id
  address       = var.member_addresses[count.index]
  protocol_port = var.protocol_port
  subnet_id     = var.member_subnet_id
}

resource "vkcs_lb_monitor" "this" {
  pool_id        = vkcs_lb_pool.this.id
  type           = "HTTP"
  delay          = 10
  timeout        = 5
  max_retries    = 3
  url_path       = var.health_url_path
  expected_codes = "200"
}
