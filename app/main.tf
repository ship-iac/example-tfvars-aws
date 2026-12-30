locals {
  replicas = {
    dev  = 3
    prod = 3
  }
}

resource "aws_ssm_parameter" "app" {
  name  = "/shipmate-example/${var.env}/tfvars/app"
  type  = "String"
  value = "replicas = ${local.replicas[var.env]}"
}
