@echo off
setlocal
echo ==== Add user to group ====
echo Purpose: Adds an existing user to an existing group.
echo.
REM Replace the placeholders before running.
REM This file uses your currently configured AWS CLI profile and region.
REM Run: aws sts get-caller-identity before creating resources.
REM
REM Prerequisites: Existing IAM user and group; iam:AddUserToGroup permission.

REM ---- EDIT THESE VALUES ----
set USER_NAME=REPLACE_WITH_USER_NAME
set GROUP_NAME=REPLACE_WITH_GROUP_NAME

REM ---- AWS CLI COMMANDS ----
aws iam add-user-to-group --user-name %USER_NAME% --group-name %GROUP_NAME%

REM ---- VERIFY ----
aws iam get-group --group-name %GROUP_NAME%

echo.
echo Finished. Review all command output and save resource IDs for the next practical.
endlocal
