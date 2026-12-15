@echo off
setlocal
echo ==== Set desired capacity ====
echo Purpose: Changes desired number of EC2 instances.
echo.
REM Replace the placeholders before running.
REM This file uses your currently configured AWS CLI profile and region.
REM Run: aws sts get-caller-identity before creating resources.
REM
REM Prerequisites: ASG exists; desired capacity must be between min and max.

REM ---- EDIT THESE VALUES ----
set ASG_NAME=REPLACE_WITH_ASG_NAME
set DESIRED=2

REM ---- AWS CLI COMMANDS ----
aws autoscaling set-desired-capacity --auto-scaling-group-name %ASG_NAME% --desired-capacity %DESIRED% --honor-cooldown

REM ---- VERIFY ----
aws autoscaling describe-auto-scaling-groups --auto-scaling-group-names %ASG_NAME% --query "AutoScalingGroups[0].[MinSize,DesiredCapacity,MaxSize]" --output table

echo.
echo Finished. Review all command output and save resource IDs for the next practical.
endlocal
