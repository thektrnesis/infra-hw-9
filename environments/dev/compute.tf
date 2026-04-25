data "vkcs_images_image" "vm" {
  name = var.image_name
}

data "vkcs_compute_flavor" "vm" {
  name = var.flavor_name
}

resource "vkcs_compute_keypair" "ssh" {
  name       = "dev-${var.stand_name}-ssh"
  public_key = var.ssh_public_key
}

module "mixed" {
  count = 2

  source             = "../../modules/instance"
  name               = "dev-mixed-${count.index + 1}"
  network_id         = module.network.network_id
  subnet_id          = module.network.subnet_id
  security_group_ids = [module.app_security_group.id]
  image_id           = data.vkcs_images_image.vm.id
  flavor_id          = data.vkcs_compute_flavor.vm.id
  availability_zone  = var.availability_zone
  volume_type        = var.volume_type
  volume_size        = var.disk_size
  key_pair_name      = vkcs_compute_keypair.ssh.name
  user_data = templatefile("${path.module}/../../templates/mixed-cloud-init.yaml.tftpl", {
    listen_port = var.app_listener_port
    html_body   = "<!doctype html><html><head><meta charset=\"utf-8\"></head><body><h1>dev-mixed-${count.index + 1}</h1></body></html>"
  })
}

module "http_listener" {
  source           = "../../modules/lb_listener"
  loadbalancer_id  = data.terraform_remote_state.core.outputs.loadbalancer_id
  name_prefix      = "dev"
  protocol_port    = var.app_listener_port
  member_subnet_id = module.network.subnet_id
  member_addresses = module.mixed[*].private_ipv4
}
