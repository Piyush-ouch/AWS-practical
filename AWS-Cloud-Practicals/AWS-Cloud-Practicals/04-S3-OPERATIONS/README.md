# Practical 4 — S3 operations (Console + AWS CLI)

S3 is an object storage service. Buckets are globally unique by name. Bucket creation and some settings differ by region.

## CLI operations
Create/list bucket, upload/download/list/copy/move/delete objects, enable versioning, inspect bucket and delete an empty bucket.

## Important
- Replace bucket names with globally unique names (lowercase, 3–63 characters).
- For `ap-south-1`, include `--create-bucket-configuration LocationConstraint=ap-south-1` when creating a bucket.
- Do not enable public access unless the practical explicitly requires it and you understand the exposure. Prefer Block Public Access.
- A bucket cannot be deleted while it contains objects or versions.
