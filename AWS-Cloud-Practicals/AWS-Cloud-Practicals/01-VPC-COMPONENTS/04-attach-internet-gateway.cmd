@echo off
setlocal
echo ==== Attach Internet Gateway ====
echo Purpose: Attaches an IGW to the VPC.
echo.
REM Replace the placeholders before running.
REM This file uses your currently configured AWS CLI profile and region.
REM Run: aws sts get-caller-identity before creating resources.
REM
REM Prerequisites: Existing VPC ID and Internet Gateway ID.

REM ---- EDIT THESE VALUES ----
set VPC_ID=REPLACE_WITH_VPC_ID
set IGW_ID=REPLACE_WITH_IGW_ID

REM ---- AWS CLI COMMANDS ----
aws ec2 attach-internet-gateway --internet-gateway-id %IGW_ID% --vpc-id %VPC_ID%

REM ---- VERIFY ----
aws ec2 describe-internet-gateways --internet-gateway-ids %IGW_ID% --output table

echo.
echo Finished. Review all command output and save resource IDs for the next practical.
endlocal
