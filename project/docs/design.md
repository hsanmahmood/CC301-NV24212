# Project design

## 1. Resources

- `reports` bucket: match reports; versioning is enabled so overwritten files can be recovered.
- Every bucket has all four public access block settings set to true.
- `archive` bucket: season archive; versioning is disabled because it is written once.
- Each bucket has the required `Unit`, `Environment`, `Owner`, and `ManagedBy` tags.

## 2. Dependencies

Each bucket has two dependent resources:

```text
bucket -> versioning
bucket -> public access block
```

## 3. Variables

`env` accepts only `dev` or `prod`. `student_id` changes between environments.
`aws_region` is configurable with a default of `us-east-1`.

## 4. Question 4: Names and tags

Names use `cc301-${env}-${lower(student_id)}-${purpose}`:

- reports: `cc301-dev-nv24212-reports`
- photos: `cc301-dev-nv24212-photos`
- archive: `cc301-dev-nv24212-archive`

Every bucket has `Unit = "CC301"`, `Environment = var.env`, `Owner = var.student_id`, and `ManagedBy = "Terraform"`.

## 5. Evidence

The saved plan proves the resources created and their absence of changes or destroys. `aws s3api get-bucket-versioning` proves versioning, and `aws s3api get-public-access-block` proves the four public-access settings.
The bucket lifecycle uses `prevent_destroy` to stop Terraform from deleting data buckets.

## Repetition choice

I use `for_each` because each bucket has a name and the league may drop one later. With `count`, removing one from the middle would shift later buckets and could replace their files. The module locals also define the shared name, tags, and versioning status once instead of repeating those expressions in resource blocks.

The module instances have used `for_each` since the project was created, so no address migration or `moved` block is needed.
