@echo off
setlocal
echo ==== Suspend or resume ASG processes ====
echo Purpose: Shows examples to suspend/resume scaling processes for controlled maintenance.
echo.
REM Replace the placeholders before running.
REM This file uses your currently configured AWS CLI profile and region.
REM Run: aws sts get-caller-identity before creating resources.
REM
REM Prerequisites: ASG exists. Use carefully; suspended processes can prevent expected scaling.

REM ---- EDIT THESE VALUES ----
set ASG_NAME=REPLACE_WITH_ASG_NAME

REM ---- AWS CLI COMMANDS ----
REM Suspend scheduled scaling:
REM aws autoscaling suspend-processes --auto-scaling-group-name %ASG_NAME% --scaling-processes ScheduledActions
REM Resume it:
REM aws autoscaling resume-processes --auto-scaling-group-name %ASG_NAME% --scaling-processes ScheduledActions

REM ---- VERIFY ----
aws autoscaling describe-auto-scaling-groups --auto-scaling-group-names %ASG_NAME% --output table

echo.
echo Finished. Review all command output and save resource IDs for the next practical.
endlocal
