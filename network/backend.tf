# TERRAMATE: GENERATED AUTOMATICALLY DO NOT EDIT

terraform {
  backend "s3" {
    bucket       = "shipmate-example-${var.env}-state-981781037707"
    encrypt      = true
    key          = "tfvars/network/terraform.tfstate"
    region       = "eu-west-1"
    use_lockfile = true
  }
}
