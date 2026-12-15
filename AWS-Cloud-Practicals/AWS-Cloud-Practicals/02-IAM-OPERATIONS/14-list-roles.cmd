@echo off
setlocal
echo ==== List IAM roles ====
echo Purpose: Lists IAM roles.
echo.
REM Replace the placeholders before running.
REM This file uses your currently configured AWS CLI profile and region.
REM Run: aws sts get-caller-identity before creating resources.
REM
REM Prerequisites: iam:ListRoles permission.

REM ---- AWS CLI COMMANDS ----
aws iam list-roles --query "Roles[].RoleName" --output table

echo.
echo Finished. Review all command output and save resource IDs for the next practical.
endlocal
