@echo off
setlocal
echo ==== Delete object ====
echo Purpose: Deletes one S3 object.
echo.
REM Replace the placeholders before running.
REM This file uses your currently configured AWS CLI profile and region.
REM Run: aws sts get-caller-identity before creating resources.
REM
REM Prerequisites: Confirm exact bucket and key; s3:DeleteObject permission.

REM ---- EDIT THESE VALUES ----
set BUCKET_NAME=REPLACE_WITH_BUCKET_NAME
set OBJECT_KEY=REPLACE_WITH_OBJECT_KEY

REM ---- AWS CLI COMMANDS ----
aws s3 rm s3://%BUCKET_NAME%/%OBJECT_KEY%

REM ---- VERIFY ----
aws s3 ls s3://%BUCKET_NAME%/%OBJECT_KEY%

echo.
echo Finished. Review all command output and save resource IDs for the next practical.
endlocal
