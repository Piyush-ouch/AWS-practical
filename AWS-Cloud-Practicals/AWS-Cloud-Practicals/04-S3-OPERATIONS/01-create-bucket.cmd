@echo off
setlocal
echo ==== Create S3 bucket ====
echo Purpose: Creates a private S3 bucket in the configured region.
echo.
REM Replace the placeholders before running.
REM This file uses your currently configured AWS CLI profile and region.
REM Run: aws sts get-caller-identity before creating resources.
REM
REM Prerequisites: s3:CreateBucket permission; bucket name globally unique.

REM ---- EDIT THESE VALUES ----
set BUCKET_NAME=<globally-unique-lowercase-bucket-name>
set REGION=ap-south-1

REM ---- AWS CLI COMMANDS ----
aws s3api create-bucket --bucket %BUCKET_NAME% --region %REGION% --create-bucket-configuration LocationConstraint=%REGION%
REM For us-east-1, omit --create-bucket-configuration.

REM ---- VERIFY ----
aws s3api head-bucket --bucket %BUCKET_NAME%

echo.
echo Finished. Review all command output and save resource IDs for the next practical.
endlocal
