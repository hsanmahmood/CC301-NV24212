# Sprint 1 remediation

| Rank | Issue | Fix | Commit |
|---|---|---|---|
| 1 | Buckets lacked public-access protection. | Enabled all four public-access block settings on every bucket. | `c35580fc98e26f9b02a80d8f7f4cedf630f6997b` |
| 2 | Terraform could destroy project buckets. | Added `prevent_destroy = true` to each bucket. | `665632e5b81ed6ca94723798db9a424f991d79ec` |
| 3 | Project Terraform configuration files were missing. | Added the root configuration, variables, outputs, and provider requirements. | `5d5b1b8f2e1a354565d88faf308b380b78825633` |
| 4 | Terraform state and generated files were not excluded from Git. | Added ignore rules for state, plans, provider data, and variable files; the refreshed history contains no tracked state file. | `31d4002` |
