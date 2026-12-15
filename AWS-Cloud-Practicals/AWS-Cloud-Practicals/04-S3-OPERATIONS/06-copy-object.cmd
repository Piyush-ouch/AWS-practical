@echo off
setlocal
echo ==== Copy object ====
echo Purpose: Copies an object within S3.
echo.
REM Replace the placeholders before running.
REM This file uses your currently configured AWS CLI profile and region.
REM Run: aws sts get-caller-identity before creating resources.
REM
REM Prerequisites: Source object exists; s3:GetObject on source and s3:PutObject on destination.

REM ---- EDIT THESE VALUES ----
set SOURCE_BUCKET=REPLACE_WITH_SOURCE_BUCKET
set SOURCE_KEY=REPLACE_WITH_SOURCE_KEY
set DEST_BUCKET=REPLACE_WITH_DESTINATION_BUCKET
set DEST_KEY=REPLACE_WITH_DESTINATION_KEY

REM ---- AWS CLI COMMANDS ----
aws s3 cp s3://%SOURCE_BUCKET%/%SOURCE_KEY% s3://%DEST_BUCKET%/%DEST_KEY%

REM ---- VERIFY ----
aws s3 ls s3://%DEST_BUCKET%/%DEST_KEY%

echo.
echo Finished. Review all command output and save resource IDs for the next practical.
endlocal
