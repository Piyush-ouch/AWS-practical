@echo off
setlocal
echo ==== Associate route table ====
echo Purpose: Associates the public route table with a subnet. Run for each public subnet.
echo.
REM Replace the placeholders before running.
REM This file uses your currently configured AWS CLI profile and region.
REM Run: aws sts get-caller-identity before creating resources.
REM
REM Prerequisites: Existing route table and subnet in the same VPC.

REM ---- EDIT THESE VALUES ----
set RT_ID=REPLACE_WITH_ROUTE_TABLE_ID
set SUBNET_ID=REPLACE_WITH_SUBNET_ID

REM ---- AWS CLI COMMANDS ----
aws ec2 associate-route-table --route-table-id %RT_ID% --subnet-id %SUBNET_ID%

REM ---- VERIFY ----
aws ec2 describe-route-tables --route-table-ids %RT_ID% --output table

echo.
echo Finished. Review all command output and save resource IDs for the next practical.
endlocal
