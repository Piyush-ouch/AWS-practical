# S3 concepts

- **Bucket:** top-level container for objects; name must be globally unique.
- **Object:** file plus metadata stored in a bucket.
- **Key:** full object name/path inside a bucket.
- **Versioning:** preserves multiple versions of an object.
- **Bucket policy:** resource-based JSON policy controlling access to a bucket and objects.
- **Block Public Access:** account/bucket-level safeguards against public exposure.
- **S3 URI:** `s3://bucket-name/object-key`.
- **`aws s3` commands:** high-level file transfer commands (`cp`, `mv`, `sync`, `ls`, `rm`).
- **`aws s3api` commands:** lower-level API operations and configuration.
