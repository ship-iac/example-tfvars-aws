locals {
  cidr = {
    dev  = "10.10.0.0/16"
    prod = "10.20.0.0/16"
  }
}

resource "aws_ssm_parameter" "network" {
  name  = "/shipmate-example/${var.env}/tfvars/network"
  type  = "String"
  value = "cidr = ${local.cidr[var.env]}"
}
