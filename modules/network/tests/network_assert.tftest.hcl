run "valid_subnet_plan" {
  command = plan

  variables {
    subnet_cidr = "10.11.0.0/24"
  }

  assert {
    condition     = module.network.subnet_cidr == "10.11.0.0/24"
    error_message = "Subnet CIDR in plan must match test input."
  }

  assert {
    condition     = module.network.network_name == "test-net"
    error_message = "Network name must be derived from name_prefix."
  }

  assert {
    condition     = module.network.subnet_name == "test-subnet"
    error_message = "Subnet name must be derived from name_prefix."
  }
}
