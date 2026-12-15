@echo off
setlocal
echo ==== Remove user from group ====
echo Purpose: Removes a user from a group.
echo.
REM Replace the placeholders before running.
REM This file uses your currently configured AWS CLI profile and region.
REM Run: aws sts get-caller-identity before creating resources.
REM
REM Prerequisites: Existing user/group; iam:RemoveUserFromGroup permission.

REM ---- EDIT THESE VALUES ----
set USER_NAME=REPLACE_WITH_USER_NAME
set GROUP_NAME=REPLACE_WITH_GROUP_NAME

REM ---- AWS CLI COMMANDS ----
aws iam remove-user-from-group --user-name %USER_NAME% --group-name %GROUP_NAME%

REM ---- VERIFY ----
aws iam get-group --group-name %GROUP_NAME%

echo.
echo Finished. Review all command output and save resource IDs for the next practical.
endlocal
