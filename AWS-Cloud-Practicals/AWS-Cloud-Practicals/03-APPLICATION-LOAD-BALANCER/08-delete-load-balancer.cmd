@echo off
setlocal
echo ==== Delete ALB ====
echo Purpose: Deletes the ALB. Delete listener/ALB before target group; deregister targets if needed.
echo.
REM Replace the placeholders before running.
REM This file uses your currently configured AWS CLI profile and region.
REM Run: aws sts get-caller-identity before creating resources.
REM
REM Prerequisites: Confirm this is your lab ALB. elbv2:DeleteLoadBalancer permission.
REM WARNING: Destructive commands are commented out intentionally.

REM ---- EDIT THESE VALUES ----
set ALB_ARN=REPLACE_WITH_LOAD_BALANCER_ARN
set TG_ARN=REPLACE_WITH_TARGET_GROUP_ARN

REM ---- AWS CLI COMMANDS ----
REM Delete ALB:
REM aws elbv2 delete-load-balancer --load-balancer-arn %ALB_ARN%
REM Wait until ALB is deleted, then delete target group:
REM aws elbv2 delete-target-group --target-group-arn %TG_ARN%

echo.
echo Finished. Review all command output and save resource IDs for the next practical.
endlocal
