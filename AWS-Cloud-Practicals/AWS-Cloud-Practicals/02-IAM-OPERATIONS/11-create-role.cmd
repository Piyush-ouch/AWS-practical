@echo off
setlocal
echo ==== Create EC2 IAM role ====
echo Purpose: Creates an EC2-trusted role using trust-ec2.json.
echo.
REM Replace the placeholders before running.
REM This file uses your currently configured AWS CLI profile and region.
REM Run: aws sts get-caller-identity before creating resources.
REM
REM Prerequisites: Run from this folder; iam:CreateRole permission.

REM ---- EDIT THESE VALUES ----
set ROLE_NAME=Practical-EC2-Role

REM ---- AWS CLI COMMANDS ----
aws iam create-role --role-name %ROLE_NAME% --assume-role-policy-document file://trust-ec2.json

REM ---- VERIFY ----
aws iam get-role --role-name %ROLE_NAME%

echo.
echo Finished. Review all command output and save resource IDs for the next practical.
endlocal
