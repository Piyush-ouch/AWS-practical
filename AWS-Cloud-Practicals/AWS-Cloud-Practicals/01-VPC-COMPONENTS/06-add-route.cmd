@echo off
setlocal
echo ==== Add default internet route ====
echo Purpose: Adds 0.0.0.0/0 route to the Internet Gateway.
echo.
REM Replace the placeholders before running.
REM This file uses your currently configured AWS CLI profile and region.
REM Run: aws sts get-caller-identity before creating resources.
REM
REM Prerequisites: Route table and IGW must already exist and IGW must be attached to the same VPC.

REM ---- EDIT THESE VALUES ----
set RT_ID=REPLACE_WITH_ROUTE_TABLE_ID
set IGW_ID=REPLACE_WITH_IGW_ID

REM ---- AWS CLI COMMANDS ----
aws ec2 create-route --route-table-id %RT_ID% --destination-cidr-block 0.0.0.0/0 --gateway-id %IGW_ID%

REM ---- VERIFY ----
aws ec2 describe-route-tables --route-table-ids %RT_ID% --output table

echo.
echo Finished. Review all command output and save resource IDs for the next practical.
endlocal
