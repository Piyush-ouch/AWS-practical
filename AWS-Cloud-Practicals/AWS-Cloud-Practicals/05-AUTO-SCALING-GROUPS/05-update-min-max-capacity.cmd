@echo off
setlocal
echo ==== Update min and max capacity ====
echo Purpose: Updates ASG minimum and maximum capacity.
echo.
REM Replace the placeholders before running.
REM This file uses your currently configured AWS CLI profile and region.
REM Run: aws sts get-caller-identity before creating resources.
REM
REM Prerequisites: ASG exists; min must not exceed max.

REM ---- EDIT THESE VALUES ----
set ASG_NAME=REPLACE_WITH_ASG_NAME
set MIN=1
set MAX=4

REM ---- AWS CLI COMMANDS ----
aws autoscaling update-auto-scaling-group --auto-scaling-group-name %ASG_NAME% --min-size %MIN% --max-size %MAX%

REM ---- VERIFY ----
aws autoscaling describe-auto-scaling-groups --auto-scaling-group-names %ASG_NAME% --output table

echo.
echo Finished. Review all command output and save resource IDs for the next practical.
endlocal
