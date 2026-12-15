@echo off
setlocal
echo ==== List IAM users ====
echo Purpose: Lists IAM users in the account.
echo.
REM Replace the placeholders before running.
REM This file uses your currently configured AWS CLI profile and region.
REM Run: aws sts get-caller-identity before creating resources.
REM
REM Prerequisites: iam:ListUsers permission.

REM ---- AWS CLI COMMANDS ----
aws iam list-users --output table

echo.
echo Finished. Review all command output and save resource IDs for the next practical.
endlocal
