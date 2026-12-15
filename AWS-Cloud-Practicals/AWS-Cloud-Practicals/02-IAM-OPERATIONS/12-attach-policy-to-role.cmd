@echo off
setlocal
echo ==== Attach policy to role ====
echo Purpose: Attaches an AWS-managed S3 read-only policy to the role.
echo.
REM Replace the placeholders before running.
REM This file uses your currently configured AWS CLI profile and region.
REM Run: aws sts get-caller-identity before creating resources.
REM
REM Prerequisites: Existing role; iam:AttachRolePolicy permission.

REM ---- EDIT THESE VALUES ----
set ROLE_NAME=REPLACE_WITH_ROLE_NAME
set POLICY_ARN=arn:aws:iam::aws:policy/AmazonS3ReadOnlyAccess

REM ---- AWS CLI COMMANDS ----
aws iam attach-role-policy --role-name %ROLE_NAME% --policy-arn %POLICY_ARN%

REM ---- VERIFY ----
aws iam list-attached-role-policies --role-name %ROLE_NAME%

echo.
echo Finished. Review all command output and save resource IDs for the next practical.
endlocal
