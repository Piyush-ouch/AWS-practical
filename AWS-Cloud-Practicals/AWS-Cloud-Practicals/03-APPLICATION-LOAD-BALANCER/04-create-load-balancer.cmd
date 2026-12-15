@echo off
setlocal
echo ==== Create Application Load Balancer ====
echo Purpose: Creates an internet-facing ALB across two Availability Zone subnets.
echo.
REM Replace the placeholders before running.
REM This file uses your currently configured AWS CLI profile and region.
REM Run: aws sts get-caller-identity before creating resources.
REM
REM Prerequisites: Two subnets in different AZs, ALB security group, and elbv2:CreateLoadBalancer permission.

REM ---- EDIT THESE VALUES ----
set ALB_NAME=practical-web-alb
set SUBNET_1=REPLACE_WITH_PUBLIC_SUBNET_ID_A
set SUBNET_2=REPLACE_WITH_PUBLIC_SUBNET_ID_B
set ALB_SG_ID=REPLACE_WITH_ALB_SECURITY_GROUP_ID

REM ---- AWS CLI COMMANDS ----
aws elbv2 create-load-balancer --name %ALB_NAME% --subnets %SUBNET_1% %SUBNET_2% --security-groups %ALB_SG_ID% --scheme internet-facing --type application --ip-address-type ipv4

REM ---- VERIFY ----
aws elbv2 describe-load-balancers --names %ALB_NAME% --output table

echo.
echo Finished. Review all command output and save resource IDs for the next practical.
endlocal
