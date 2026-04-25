resource "vkcs_networking_port" "this" {
  name                         = "${var.name}-eth0"
  network_id                   = var.network_id
  admin_state_up               = true
  security_group_ids           = var.security_group_ids
  full_security_groups_control = true

  fixed_ip {
    subnet_id = var.subnet_id
  }
}

resource "vkcs_blockstorage_volume" "root" {
  name              = "${var.name}-root"
  size              = var.volume_size
  volume_type       = var.volume_type
  image_id          = var.image_id
  availability_zone = var.availability_zone
}

resource "vkcs_compute_instance" "this" {
  name              = var.name
  flavor_id         = var.flavor_id
  availability_zone = var.availability_zone
  key_pair          = var.key_pair_name != "" ? var.key_pair_name : null
  config_drive      = true

  block_device {
    uuid                  = vkcs_blockstorage_volume.root.id
    source_type           = "volume"
    boot_index            = 0
    destination_type      = "volume"
    delete_on_termination = true
  }

  network {
    port = vkcs_networking_port.this.id
  }

  user_data = var.user_data != "" ? var.user_data : null
}
