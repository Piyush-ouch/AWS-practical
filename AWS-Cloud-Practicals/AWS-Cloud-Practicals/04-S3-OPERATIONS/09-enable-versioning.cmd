@echo off
setlocal
echo ==== Enable bucket versioning ====
echo Purpose: Enables versioning for a bucket.
echo.
REM Replace the placeholders before running.
REM This file uses your currently configured AWS CLI profile and region.
REM Run: aws sts get-caller-identity before creating resources.
REM
REM Prerequisites: Bucket exists; s3:PutBucketVersioning permission.

REM ---- EDIT THESE VALUES ----
set BUCKET_NAME=REPLACE_WITH_BUCKET_NAME

REM ---- AWS CLI COMMANDS ----
aws s3api put-bucket-versioning --bucket %BUCKET_NAME% --versioning-configuration Status=Enabled

REM ---- VERIFY ----
aws s3api get-bucket-versioning --bucket %BUCKET_NAME%

echo.
echo Finished. Review all command output and save resource IDs for the next practical.
endlocal
