@echo off
setlocal
echo ==== IAM cleanup reference ====
echo Purpose: Shows safe cleanup commands; run only after detaching policies and removing dependencies.
echo.
REM Replace the placeholders before running.
REM This file uses your currently configured AWS CLI profile and region.
REM Run: aws sts get-caller-identity before creating resources.
REM
REM Prerequisites: Verify names and ARNs. iam:DeleteRole, iam:DeletePolicy, iam:DeleteGroup and iam:DeleteUser permissions as applicable.
REM WARNING: Cleanup is commented out to prevent accidental deletion.

REM ---- EDIT THESE VALUES ----
set ROLE_NAME=REPLACE_WITH_ROLE_NAME
set GROUP_NAME=REPLACE_WITH_GROUP_NAME
set USER_NAME=REPLACE_WITH_USER_NAME
set POLICY_ARN=REPLACE_WITH_POLICY_ARN

REM ---- AWS CLI COMMANDS ----
REM Example sequence for a role:
REM aws iam list-attached-role-policies --role-name %ROLE_NAME%
REM aws iam detach-role-policy --role-name %ROLE_NAME% --policy-arn <POLICY_ARN>
REM aws iam delete-role --role-name %ROLE_NAME%
REM For a group, remove all users and detach policies before delete:
REM aws iam get-group --group-name %GROUP_NAME%
REM aws iam delete-group --group-name %GROUP_NAME%
REM For a user, remove keys, login profile, group membership and attached policies first.
REM For a customer-managed policy, delete non-default versions before delete-policy:
REM aws iam delete-policy-version --policy-arn %POLICY_ARN% --version-id <NON_DEFAULT_VERSION_ID>
REM aws iam delete-policy --policy-arn %POLICY_ARN%

echo.
echo Finished. Review all command output and save resource IDs for the next practical.
endlocal
