@echo off
setlocal
echo ==== Check target health ====
echo Purpose: Shows whether registered targets are healthy.
echo.
REM Replace the placeholders before running.
REM This file uses your currently configured AWS CLI profile and region.
REM Run: aws sts get-caller-identity before creating resources.
REM
REM Prerequisites: Target group exists and targets are registered.

REM ---- EDIT THESE VALUES ----
set TG_ARN=REPLACE_WITH_TARGET_GROUP_ARN

REM ---- AWS CLI COMMANDS ----
aws elbv2 describe-target-health --target-group-arn %TG_ARN% --output table

REM ---- VERIFY ----
Target state should become healthy. Check web server, port, security groups, route and health-check path if unhealthy.

echo.
echo Finished. Review all command output and save resource IDs for the next practical.
endlocal
