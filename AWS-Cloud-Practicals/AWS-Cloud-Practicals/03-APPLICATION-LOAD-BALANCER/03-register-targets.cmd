@echo off
setlocal
echo ==== Register EC2 targets ====
echo Purpose: Registers EC2 instances in the target group.
echo.
REM Replace the placeholders before running.
REM This file uses your currently configured AWS CLI profile and region.
REM Run: aws sts get-caller-identity before creating resources.
REM
REM Prerequisites: Running EC2 instances in the same VPC; web server listens on port 80; target instance SG allows port 80 from ALB SG.

REM ---- EDIT THESE VALUES ----
set TG_ARN=REPLACE_WITH_TARGET_GROUP_ARN
set INSTANCE_ID=REPLACE_WITH_EC2_INSTANCE_ID

REM ---- AWS CLI COMMANDS ----
aws elbv2 register-targets --target-group-arn %TG_ARN% --targets Id=%INSTANCE_ID%,Port=80

REM ---- VERIFY ----
aws elbv2 describe-target-health --target-group-arn %TG_ARN% --output table

echo.
echo Finished. Review all command output and save resource IDs for the next practical.
endlocal
