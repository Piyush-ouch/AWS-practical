@echo off
setlocal
echo ==== Attach policy to group ====
echo Purpose: Attaches a managed policy to a group.
echo.
REM Replace the placeholders before running.
REM This file uses your currently configured AWS CLI profile and region.
REM Run: aws sts get-caller-identity before creating resources.
REM
REM Prerequisites: Existing group and policy ARN; iam:AttachGroupPolicy permission.

REM ---- EDIT THESE VALUES ----
set GROUP_NAME=REPLACE_WITH_GROUP_NAME
set POLICY_ARN=REPLACE_WITH_POLICY_ARN

REM ---- AWS CLI COMMANDS ----
aws iam attach-group-policy --group-name %GROUP_NAME% --policy-arn %POLICY_ARN%

REM ---- VERIFY ----
aws iam list-attached-group-policies --group-name %GROUP_NAME%

echo.
echo Finished. Review all command output and save resource IDs for the next practical.
endlocal
