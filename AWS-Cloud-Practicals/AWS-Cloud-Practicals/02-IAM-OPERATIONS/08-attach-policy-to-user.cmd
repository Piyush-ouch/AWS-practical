@echo off
setlocal
echo ==== Attach policy to user ====
echo Purpose: Attaches an existing managed policy to a user.
echo.
REM Replace the placeholders before running.
REM This file uses your currently configured AWS CLI profile and region.
REM Run: aws sts get-caller-identity before creating resources.
REM
REM Prerequisites: Existing user and policy ARN; iam:AttachUserPolicy permission.

REM ---- EDIT THESE VALUES ----
set USER_NAME=REPLACE_WITH_USER_NAME
set POLICY_ARN=REPLACE_WITH_POLICY_ARN

REM ---- AWS CLI COMMANDS ----
aws iam attach-user-policy --user-name %USER_NAME% --policy-arn %POLICY_ARN%

REM ---- VERIFY ----
aws iam list-attached-user-policies --user-name %USER_NAME%

echo.
echo Finished. Review all command output and save resource IDs for the next practical.
endlocal
