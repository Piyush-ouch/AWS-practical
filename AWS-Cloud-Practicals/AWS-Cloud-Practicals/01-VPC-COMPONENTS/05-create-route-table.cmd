@echo off
setlocal
echo ==== Create route table ====
echo Purpose: Creates a route table in the VPC.
echo.
REM Replace the placeholders before running.
REM This file uses your currently configured AWS CLI profile and region.
REM Run: aws sts get-caller-identity before creating resources.
REM
REM Prerequisites: Existing VPC.

REM ---- EDIT THESE VALUES ----
set VPC_ID=REPLACE_WITH_VPC_ID
set RT_NAME=Public-Route-Table

REM ---- AWS CLI COMMANDS ----
aws ec2 create-route-table --vpc-id %VPC_ID% --tag-specifications "ResourceType=route-table,Tags=[{Key=Name,Value=%RT_NAME%}]"
REM Copy RouteTableId.

REM ---- VERIFY ----
aws ec2 describe-route-tables --filters Name=vpc-id,Values=%VPC_ID% --output table

echo.
echo Finished. Review all command output and save resource IDs for the next practical.
endlocal
