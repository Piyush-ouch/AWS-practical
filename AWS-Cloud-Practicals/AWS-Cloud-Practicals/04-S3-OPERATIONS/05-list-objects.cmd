@echo off
setlocal
echo ==== List objects ====
echo Purpose: Lists objects in a bucket or prefix.
echo.
REM Replace the placeholders before running.
REM This file uses your currently configured AWS CLI profile and region.
REM Run: aws sts get-caller-identity before creating resources.
REM
REM Prerequisites: s3:ListBucket permission.

REM ---- EDIT THESE VALUES ----
set BUCKET_NAME=REPLACE_WITH_BUCKET_NAME
set PREFIX=uploads/

REM ---- AWS CLI COMMANDS ----
aws s3 ls s3://%BUCKET_NAME%/%PREFIX% --recursive

REM ---- VERIFY ----
aws s3api list-objects-v2 --bucket %BUCKET_NAME% --prefix %PREFIX% --output table

echo.
echo Finished. Review all command output and save resource IDs for the next practical.
endlocal
