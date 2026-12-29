# TERRAMATE: GENERATED AUTOMATICALLY DO NOT EDIT

terraform {
  backend "s3" {
    bucket       = "shipmate-example-${var.env}-state-${var.account_id}"
    encrypt      = true
    key          = "tfvars/app/terraform.tfstate"
    region       = "eu-west-1"
    use_lockfile = true
  }
}
