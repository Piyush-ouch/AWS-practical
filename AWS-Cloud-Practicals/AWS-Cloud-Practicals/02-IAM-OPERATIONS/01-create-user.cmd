@echo off
setlocal
echo ==== Create IAM user ====
echo Purpose: Creates a user without console password or access keys.
echo.
REM Replace the placeholders before running.
REM This file uses your currently configured AWS CLI profile and region.
REM Run: aws sts get-caller-identity before creating resources.
REM
REM Prerequisites: iam:CreateUser and iam:GetUser permissions.

REM ---- EDIT THESE VALUES ----
set USER_NAME=student-demo

REM ---- AWS CLI COMMANDS ----
aws iam create-user --user-name %USER_NAME% --tags Key=Purpose,Value=AWS-Practical

REM ---- VERIFY ----
aws iam get-user --user-name %USER_NAME%

echo.
echo Finished. Review all command output and save resource IDs for the next practical.
endlocal
