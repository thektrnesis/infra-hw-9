data "vkcs_images_image" "vm" {
  name = var.image_name
}

data "vkcs_compute_flavor" "vm" {
  name = var.flavor_name
}

resource "vkcs_compute_keypair" "ssh" {
  name       = "prod-${var.stand_name}-ssh"
  public_key = var.ssh_public_key
}

module "backend" {
  count = 2

  source             = "../../modules/instance"
  name               = "prod-back-${count.index + 1}"
  network_id         = module.network.network_id
  subnet_id          = module.network.subnet_id
  security_group_ids = [module.app_security_group.id]
  image_id           = data.vkcs_images_image.vm.id
  flavor_id          = data.vkcs_compute_flavor.vm.id
  availability_zone  = var.availability_zone
  volume_type        = var.volume_type
  volume_size        = var.disk_size
  key_pair_name      = vkcs_compute_keypair.ssh.name
  user_data = templatefile("${path.module}/../../templates/nginx-cloud-init.yaml.tftpl", {
    listen_port = 80
    html_body   = "<!doctype html><html><head><meta charset=\"utf-8\"></head><body><h1>prod-back-${count.index + 1}</h1></body></html>"
  })
}

module "front" {
  count = 2

  source             = "../../modules/instance"
  name               = "prod-front-${count.index + 1}"
  network_id         = module.network.network_id
  subnet_id          = module.network.subnet_id
  security_group_ids = [module.app_security_group.id]
  image_id           = data.vkcs_images_image.vm.id
  flavor_id          = data.vkcs_compute_flavor.vm.id
  availability_zone  = var.availability_zone
  volume_type        = var.volume_type
  volume_size        = var.disk_size
  key_pair_name      = vkcs_compute_keypair.ssh.name
  user_data = templatefile("${path.module}/../../templates/haproxy-cloud-init.yaml.tftpl", {
    listen_port = var.app_listener_port
    backend_ips = module.backend[*].private_ipv4
  })
}

module "http_listener" {
  source           = "../../modules/lb_listener"
  loadbalancer_id  = data.terraform_remote_state.core.outputs.loadbalancer_id
  name_prefix      = "prod"
  protocol_port    = var.app_listener_port
  member_subnet_id = module.network.subnet_id
  member_addresses = module.front[*].private_ipv4
}
