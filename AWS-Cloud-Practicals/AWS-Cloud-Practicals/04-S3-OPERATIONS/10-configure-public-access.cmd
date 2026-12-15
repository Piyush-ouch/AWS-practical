@echo off
setlocal
echo ==== Inspect public access block ====
echo Purpose: Inspects Block Public Access settings. Keep blocking public access for normal practicals.
echo.
REM Replace the placeholders before running.
REM This file uses your currently configured AWS CLI profile and region.
REM Run: aws sts get-caller-identity before creating resources.
REM
REM Prerequisites: s3:GetPublicAccessBlock permission.

REM ---- EDIT THESE VALUES ----
set BUCKET_NAME=REPLACE_WITH_BUCKET_NAME

REM ---- AWS CLI COMMANDS ----
aws s3api get-public-access-block --bucket %BUCKET_NAME%

REM ---- VERIFY ----
Review all four settings. Do not disable them just to make an upload/download work.

echo.
echo Finished. Review all command output and save resource IDs for the next practical.
endlocal
