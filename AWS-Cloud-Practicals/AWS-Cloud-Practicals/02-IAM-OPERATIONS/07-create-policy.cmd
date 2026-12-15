@echo off
setlocal
echo ==== Create customer-managed policy ====
echo Purpose: Creates a read-only S3 policy from the JSON file in this folder.
echo.
REM Replace the placeholders before running.
REM This file uses your currently configured AWS CLI profile and region.
REM Run: aws sts get-caller-identity before creating resources.
REM
REM Prerequisites: Run from this folder; iam:CreatePolicy permission. Edit bucket placeholder in s3-readonly-policy.json first.

REM ---- EDIT THESE VALUES ----
set POLICY_NAME=Practical-S3-ReadOnly

REM ---- AWS CLI COMMANDS ----
aws iam create-policy --policy-name %POLICY_NAME% --policy-document file://s3-readonly-policy.json

REM ---- VERIFY ----
aws iam list-policies --scope Local --query "Policies[?PolicyName=='%POLICY_NAME%']" --output table

echo.
echo Finished. Review all command output and save resource IDs for the next practical.
endlocal
