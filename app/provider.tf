# TERRAMATE: GENERATED AUTOMATICALLY DO NOT EDIT

language {
  compatible_with {
    opentofu = ">= 1.13"
  }
}
terraform {
  required_version = ">= 1.13"
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.75"
    }
  }
}
provider "aws" {
  region = "eu-west-1"
}
