@echo off
setlocal
echo ==== Describe ASG ====
echo Purpose: Shows ASG settings and attached instances.
echo.
REM Replace the placeholders before running.
REM This file uses your currently configured AWS CLI profile and region.
REM Run: aws sts get-caller-identity before creating resources.
REM
REM Prerequisites: ASG exists.

REM ---- EDIT THESE VALUES ----
set ASG_NAME=REPLACE_WITH_ASG_NAME

REM ---- AWS CLI COMMANDS ----
aws autoscaling describe-auto-scaling-groups --auto-scaling-group-names %ASG_NAME% --output table
aws autoscaling describe-scaling-activities --auto-scaling-group-name %ASG_NAME% --max-items 10 --output table

REM ---- VERIFY ----
Check desired/min/max capacity and scaling activity status.

echo.
echo Finished. Review all command output and save resource IDs for the next practical.
endlocal
