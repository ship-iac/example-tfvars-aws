locals {
  replicas = {
    dev  = 2
    prod = 3
  }
}

resource "aws_ssm_parameter" "app" {
  name  = "/shipmate-example/${var.env}/tfvars/app"
  type  = "String"
  value = "replicas = ${local.replicas[var.env]}"
}
