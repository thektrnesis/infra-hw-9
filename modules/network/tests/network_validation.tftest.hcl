run "invalid_subnet_cidr" {
  command = plan

  variables {
    subnet_cidr = "not-a-cidr"
  }

  expect_failures = [var.subnet_cidr]
}
