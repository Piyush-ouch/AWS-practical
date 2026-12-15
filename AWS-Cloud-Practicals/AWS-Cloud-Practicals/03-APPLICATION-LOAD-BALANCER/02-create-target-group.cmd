@echo off
setlocal
echo ==== Create target group ====
echo Purpose: Creates an HTTP target group with health check path /.
echo.
REM Replace the placeholders before running.
REM This file uses your currently configured AWS CLI profile and region.
REM Run: aws sts get-caller-identity before creating resources.
REM
REM Prerequisites: VPC exists; elbv2:CreateTargetGroup permission.

REM ---- EDIT THESE VALUES ----
set VPC_ID=REPLACE_WITH_VPC_ID
set TG_NAME=practical-web-tg

REM ---- AWS CLI COMMANDS ----
aws elbv2 create-target-group --name %TG_NAME% --protocol HTTP --port 80 --vpc-id %VPC_ID% --target-type instance --health-check-protocol HTTP --health-check-path /

REM ---- VERIFY ----
aws elbv2 describe-target-groups --names %TG_NAME% --output table

echo.
echo Finished. Review all command output and save resource IDs for the next practical.
endlocal
