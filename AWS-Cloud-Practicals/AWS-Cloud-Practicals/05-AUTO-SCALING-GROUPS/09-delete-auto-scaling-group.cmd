@echo off
setlocal
echo ==== Delete ASG and launch template ====
echo Purpose: Deletes the ASG and then the launch template after the group is gone.
echo.
REM Replace the placeholders before running.
REM This file uses your currently configured AWS CLI profile and region.
REM Run: aws sts get-caller-identity before creating resources.
REM
REM Prerequisites: Verify group and template are disposable lab resources. Termination of ASG instances can occur.
REM WARNING: Destructive commands are commented out. --force-delete terminates instances.

REM ---- EDIT THESE VALUES ----
set ASG_NAME=REPLACE_WITH_ASG_NAME
set LT_NAME=REPLACE_WITH_LAUNCH_TEMPLATE_NAME

REM ---- AWS CLI COMMANDS ----
REM Delete ASG and terminate its instances:
REM aws autoscaling delete-auto-scaling-group --auto-scaling-group-name %ASG_NAME% --force-delete
REM After the ASG is deleted, remove the launch template:
REM aws ec2 delete-launch-template --launch-template-name %LT_NAME%

echo.
echo Finished. Review all command output and save resource IDs for the next practical.
endlocal
