# S3 practical using AWS Management Console

## Create a bucket
1. Sign in to AWS Console and open **S3**.
2. Choose **Create bucket**.
3. Enter a globally unique bucket name (lowercase, 3–63 characters).
4. Select the required AWS Region (e.g. Asia Pacific (Mumbai) `ap-south-1`).
5. Keep **Block all public access** enabled for a normal private lab bucket.
6. Leave versioning disabled initially unless your practical asks to enable it.
7. Choose **Create bucket**.

## Upload an object
1. Open the bucket.
2. Choose **Upload** → **Add files** or **Add folder**.
3. Select the file.
4. Review permissions and properties; do not grant public access for a normal lab.
5. Choose **Upload**.

## Download and delete an object
1. Open the bucket and select the object.
2. Choose **Download** to download it.
3. To remove it, select the object and choose **Delete**; confirm the object name.

## Enable versioning
1. Open the bucket → **Properties**.
2. Find **Bucket Versioning** → **Edit**.
3. Select **Enable** and save changes.
4. Upload a new version of an object and inspect the **Show versions** option.

## Verify bucket permissions
1. Open **Permissions**.
2. Inspect **Block public access**, bucket policy and access points.
3. Keep public access blocked unless a controlled exercise requires otherwise.
