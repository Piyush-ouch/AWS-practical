@echo off
setlocal
echo ==== Create IAM group ====
echo Purpose: Creates an IAM group.
echo.
REM Replace the placeholders before running.
REM This file uses your currently configured AWS CLI profile and region.
REM Run: aws sts get-caller-identity before creating resources.
REM
REM Prerequisites: iam:CreateGroup permission.

REM ---- EDIT THESE VALUES ----
set GROUP_NAME=Practical-ReadOnly

REM ---- AWS CLI COMMANDS ----
aws iam create-group --group-name %GROUP_NAME%

REM ---- VERIFY ----
aws iam get-group --group-name %GROUP_NAME%

echo.
echo Finished. Review all command output and save resource IDs for the next practical.
endlocal
