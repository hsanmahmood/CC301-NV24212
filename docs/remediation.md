# Part 1 remediation

The Part 1 audit is recorded in [`week01-audit.md`](./week01-audit.md).

## Ranked problems

| Rank | Problem | Status |
|---|---|---|
| 1 | Terraform buckets had no `prevent_destroy` protection. | Fixed in `665632e`. |
| 2 | Only the photos bucket had an explicit public-access block. | Fixed in `c35580f`; all buckets are now protected. |
| 3 | The project structure was previously reported as missing the main Terraform files. | Resolved: the working project contains `README.md`, `main.tf`, `variables.tf`, `outputs.tf`, and `versions.tf`. |
| 4 | Part 2 validation, refactor, and plan evidence was missing. | Fixed by the Week 8 evidence files. |
| 5 | The Part 1 audit reported style and repository housekeeping issues, including the deprecated `dynamodb_table` backend argument and an unavailable `gh` command. | The backend warning remains; `gh` is still unavailable, so these are noted for follow-up. |

The audit also reported committed state files in an earlier project history. The current project history does not contain a Terraform state file, and state files remain ignored by `.gitignore`.

## Checks after fixes

- The deletion-protection fix passed `terraform validate` and a plan with `0 to destroy`.
- The public-access fix passed `terraform validate` and a plan with `0 to destroy`.
- No Terraform plan was applied.
