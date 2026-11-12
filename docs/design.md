# Week 8 design

## Deduplication

The tagged-bucket module repeated the bucket name expression, tag values, and
versioning status expression inside resource blocks. A `locals` block now
defines these values once and the resources reuse them. This is the smallest
appropriate change because the resources already belong to one module and
their Terraform addresses do not change. No `moved` block is needed.

## Safety guards

Every `aws_s3_bucket.this` resource has `prevent_destroy = true` because the
buckets hold project data. Every bucket also has an
`aws_s3_bucket_public_access_block` resource with all four settings enabled.
The root `env` variable accepts only `dev` and `prod`, which prevents plans
from using an unsupported environment.

`prevent_destroy` has two limitations:

1. It does not stop someone deleting a bucket through the AWS console.
2. It does not protect a resource if someone removes its resource block and
   lifecycle rule from the code.

The guard blocks Terraform destruction in plans; it does not replace AWS
permissions, backups, or versioning.
