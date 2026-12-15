@echo off
setlocal
echo ==== Delete empty bucket ====
echo Purpose: Deletes an empty bucket only.
echo.
REM Replace the placeholders before running.
REM This file uses your currently configured AWS CLI profile and region.
REM Run: aws sts get-caller-identity before creating resources.
REM
REM Prerequisites: Bucket must be empty, including all object versions and delete markers; s3:DeleteBucket permission.
REM WARNING: aws s3 rb may recursively delete objects when --force is used. This file intentionally does not use --force.

REM ---- EDIT THESE VALUES ----
set BUCKET_NAME=REPLACE_WITH_BUCKET_NAME

REM ---- AWS CLI COMMANDS ----
REM First inspect contents:
aws s3 ls s3://%BUCKET_NAME% --recursive
REM Delete only if you are certain the bucket is a disposable lab bucket:
REM aws s3 rb s3://%BUCKET_NAME%

echo.
echo Finished. Review all command output and save resource IDs for the next practical.
endlocal
