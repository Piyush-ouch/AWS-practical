@echo off
setlocal
echo ==== Download object ====
echo Purpose: Downloads an S3 object to your computer.
echo.
REM Replace the placeholders before running.
REM This file uses your currently configured AWS CLI profile and region.
REM Run: aws sts get-caller-identity before creating resources.
REM
REM Prerequisites: Object exists; s3:GetObject permission.

REM ---- EDIT THESE VALUES ----
set BUCKET_NAME=REPLACE_WITH_BUCKET_NAME
set OBJECT_KEY=uploads/your-file.txt
set LOCAL_FILE=C:\temp\downloaded-file.txt

REM ---- AWS CLI COMMANDS ----
aws s3 cp s3://%BUCKET_NAME%/%OBJECT_KEY% "%LOCAL_FILE%"

REM ---- VERIFY ----
dir "%LOCAL_FILE%"

echo.
echo Finished. Review all command output and save resource IDs for the next practical.
endlocal
