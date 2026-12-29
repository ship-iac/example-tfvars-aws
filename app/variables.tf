variable "env" {
  description = "Environment name, set by .github/shipmate-config.yml."
  type        = string
}

variable "account_id" {
  description = "AWS account that ends every bucket name, from the GitHub variable AWS_ACCOUNT_ID."
  type        = string
}
