@echo off
setlocal
echo ==== Delete IAM user ====
echo Purpose: Deletes a user only after removing access keys, policies, group memberships and signing profile.
echo.
REM Replace the placeholders before running.
REM This file uses your currently configured AWS CLI profile and region.
REM Run: aws sts get-caller-identity before creating resources.
REM
REM Prerequisites: iam:DeleteUser and related cleanup permissions.
REM WARNING: Delete is commented out until dependencies are cleaned up.

REM ---- EDIT THESE VALUES ----
set USER_NAME=REPLACE_WITH_USER_NAME

REM ---- AWS CLI COMMANDS ----
REM First inspect user and attached resources:
aws iam get-user --user-name %USER_NAME%
aws iam list-access-keys --user-name %USER_NAME%
aws iam list-groups-for-user --user-name %USER_NAME%
aws iam list-attached-user-policies --user-name %USER_NAME%
REM Delete only after all dependencies have been removed:
REM aws iam delete-user --user-name %USER_NAME%

REM ---- VERIFY ----
aws iam get-user --user-name %USER_NAME%

echo.
echo Finished. Review all command output and save resource IDs for the next practical.
endlocal
