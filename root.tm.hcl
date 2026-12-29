# One state bucket per environment, from one block: OpenTofu reads the variables before it opens the backend.
generate_hcl "backend.tf" {
  content {
    terraform {
      backend "s3" {
        bucket       = "shipmate-example-${var.env}-state-${var.account_id}"
        encrypt      = true
        key          = "tfvars${terramate.stack.path.absolute}/terraform.tfstate"
        region       = "eu-west-1"
        use_lockfile = true
      }
    }
  }
}

generate_hcl "provider.tf" {
  content {
    # OpenTofu ignores required_version in a .tf file, and tflint asks for it.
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
  }
}
