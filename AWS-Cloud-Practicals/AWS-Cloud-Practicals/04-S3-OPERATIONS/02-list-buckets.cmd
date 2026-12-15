@echo off
setlocal
echo ==== List S3 buckets ====
echo Purpose: Lists buckets in the account.
echo.
REM Replace the placeholders before running.
REM This file uses your currently configured AWS CLI profile and region.
REM Run: aws sts get-caller-identity before creating resources.
REM
REM Prerequisites: s3:ListAllMyBuckets permission.

REM ---- AWS CLI COMMANDS ----
aws s3 ls
aws s3api list-buckets --query "Buckets[].Name" --output table

echo.
echo Finished. Review all command output and save resource IDs for the next practical.
endlocal
