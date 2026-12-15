@echo off
setlocal
echo ==== Create access key ====
echo Purpose: Creates a long-term access key for an IAM user. Avoid this unless the practical specifically requires it.
echo.
REM Replace the placeholders before running.
REM This file uses your currently configured AWS CLI profile and region.
REM Run: aws sts get-caller-identity before creating resources.
REM
REM Prerequisites: Existing IAM user; iam:CreateAccessKey permission.
REM WARNING: SecretAccessKey is shown only at creation. Do not save it in this repository, a screenshot, or chat.

REM ---- EDIT THESE VALUES ----
set USER_NAME=REPLACE_WITH_USER_NAME

REM ---- AWS CLI COMMANDS ----
aws iam create-access-key --user-name %USER_NAME%

REM ---- VERIFY ----
aws iam list-access-keys --user-name %USER_NAME%

echo.
echo Finished. Review all command output and save resource IDs for the next practical.
endlocal
