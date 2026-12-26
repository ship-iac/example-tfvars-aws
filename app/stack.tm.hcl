stack {
  name  = "app"
  id    = "example-tfvars-aws-app"
  tags  = ["env/dev", "env/prod"]
  after = ["/network"]
}
