@echo off
setlocal
echo ==== Upload object ====
echo Purpose: Uploads a local file to S3.
echo.
REM Replace the placeholders before running.
REM This file uses your currently configured AWS CLI profile and region.
REM Run: aws sts get-caller-identity before creating resources.
REM
REM Prerequisites: Bucket exists; s3:PutObject permission; local file path exists.

REM ---- EDIT THESE VALUES ----
set BUCKET_NAME=REPLACE_WITH_BUCKET_NAME
set LOCAL_FILE=C:\path\to\your-file.txt
set OBJECT_KEY=uploads/your-file.txt

REM ---- AWS CLI COMMANDS ----
aws s3 cp "%LOCAL_FILE%" s3://%BUCKET_NAME%/%OBJECT_KEY%

REM ---- VERIFY ----
aws s3 ls s3://%BUCKET_NAME%/%OBJECT_KEY%

echo.
echo Finished. Review all command output and save resource IDs for the next practical.
endlocal
