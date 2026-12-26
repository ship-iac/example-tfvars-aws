# example-tfvars-aws

[shipmate](https://github.com/ship-iac/shipmate) on AWS with the tfvars layout: each component is written once and runs once per environment. [OpenTofu](https://opentofu.org/) builds it, [Terramate](https://terramate.io/) orders it, and shipmate plans and applies it from pull requests.

| Component | Applies after | Creates in `dev` and in `prod` |
| --- | --- | --- |
| [`network`](network) | | one SSM parameter that stands for a network |
| [`app`](app) | `network` | one SSM parameter that stands for an application |

```
.github/shipmate-config.yml   environments, roles, order
root.tm.hcl                   generates backend.tf and provider.tf in each component
network/  app/                main.tf, variables.tf and outputs.tf, written by hand
policy/                       naming rules that lint checks
```

## One configuration, separate state

[`.github/shipmate-config.yml`](.github/shipmate-config.yml) sets `TF_VAR_env` for each environment. Everything else follows from it:

| | `dev` | `prod` |
| --- | --- | --- |
| State bucket | `shipmate-example-dev-state-…` | `shipmate-example-prod-state-…` |
| Parameters | `/shipmate-example/dev/tfvars/` | `/shipmate-example/prod/tfvars/` |
| Roles | `shipmate-example-dev-plan`, `shipmate-example-dev-apply` | `shipmate-example-prod-plan`, `shipmate-example-prod-apply` |

- `backend.tf` names the bucket as `shipmate-example-${var.env}-state-…`. OpenTofu reads the variable before it opens the backend, so one file serves both environments.
- Of these buckets and parameters, each role reaches only those of its own environment. The names alone separate nothing.
- A plan role only reads. An apply role also writes. Every role can list the names of all parameters in the account, not their values.
- Values that differ per environment, such as `cidr`, are in `main.tf`. A pull request that changes one shows its plan. A value in `shipmate-config.yml` is read from the default branch, so the pull request that changes it plans nothing.

This separates the roles, not people. A component's tags choose its environments, so whoever can push a branch can run code with the plan role of either one.

shipmate's [`docs/aws.md`](https://github.com/ship-iac/shipmate/blob/main/docs/aws.md) explains an S3 backend, the roles and the login. Its own example uses one bucket and a separate state role. Here each environment has its own bucket, and the plan and apply roles reach it directly.

## Do not copy

- **No required review.** One person maintains this sample. Require an approval in the branch rules: `shipmate apply` then refuses until the pull request has one.

## Change a component

1. Edit `main.tf`, `variables.tf` or `outputs.tf`. For `backend.tf` and `provider.tf`, edit `root.tm.hcl` and run `terramate generate`.
2. Open a pull request. shipmate comments the plan of each environment.
3. When the plans look right and `lint` is green, comment `shipmate apply`. `dev` finishes before `prod` starts.
4. Merge when `shipmate / gate` is green too.

A new component or environment also needs its entry in [`policy/resources.rego`](policy/resources.rego), and a new environment its name in the plan loop of [`.github/workflows/lint.yml`](.github/workflows/lint.yml).

## Lint

The `lint` check runs on every pull request and needs no cloud login:

| Tool | Refuses |
| --- | --- |
| `tofu fmt` | unformatted files |
| [tflint](https://github.com/terraform-linters/tflint) | a missing `main.tf`, `variables.tf` or `outputs.tf`, a variable or output declared in another file, and a name that is not snake case |
| [OPA](https://www.openpolicyagent.org/), file names | a `.tf` or `.tofu` file, or its `.json` form, not named `main.tf`, `variables.tf`, `outputs.tf`, `backend.tf` or `provider.tf` |
| OPA, planned resources | a plan of any component and environment that differs from the list in `policy/resources.rego` in type or name |

[`.github/workflows/lint.yml`](.github/workflows/lint.yml) holds the commands, and [`policy/`](policy) the OPA rules with their tests.

## License

Apache License 2.0. See [LICENSE](LICENSE).
