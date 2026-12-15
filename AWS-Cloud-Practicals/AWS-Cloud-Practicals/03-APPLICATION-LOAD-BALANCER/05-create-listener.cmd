@echo off
setlocal
echo ==== Create HTTP listener ====
echo Purpose: Creates an HTTP listener forwarding requests to the target group.
echo.
REM Replace the placeholders before running.
REM This file uses your currently configured AWS CLI profile and region.
REM Run: aws sts get-caller-identity before creating resources.
REM
REM Prerequisites: ALB and target group already exist.

REM ---- EDIT THESE VALUES ----
set ALB_ARN=REPLACE_WITH_LOAD_BALANCER_ARN
set TG_ARN=REPLACE_WITH_TARGET_GROUP_ARN

REM ---- AWS CLI COMMANDS ----
aws elbv2 create-listener --load-balancer-arn %ALB_ARN% --protocol HTTP --port 80 --default-actions Type=forward,TargetGroupArn=%TG_ARN%

REM ---- VERIFY ----
aws elbv2 describe-listeners --load-balancer-arn %ALB_ARN% --output table

echo.
echo Finished. Review all command output and save resource IDs for the next practical.
endlocal
