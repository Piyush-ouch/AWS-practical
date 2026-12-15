@echo off
setlocal
echo ==== Create Internet Gateway ====
echo Purpose: Creates an Internet Gateway (IGW).
echo.
REM Replace the placeholders before running.
REM This file uses your currently configured AWS CLI profile and region.
REM Run: aws sts get-caller-identity before creating resources.
REM
REM Prerequisites: VPC practical started; ec2:CreateInternetGateway permission.

REM ---- EDIT THESE VALUES ----
set IGW_NAME=AWS-Practical-IGW

REM ---- AWS CLI COMMANDS ----
aws ec2 create-internet-gateway --tag-specifications "ResourceType=internet-gateway,Tags=[{Key=Name,Value=%IGW_NAME%}]"
REM Copy InternetGatewayId.

REM ---- VERIFY ----
aws ec2 describe-internet-gateways --filters Name=tag:Name,Values=%IGW_NAME% --output table

echo.
echo Finished. Review all command output and save resource IDs for the next practical.
endlocal
