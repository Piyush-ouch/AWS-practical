@echo off
setlocal
echo ==== Verify VPC components ====
echo Purpose: Displays VPC, subnet, IGW, route table and security group details.
echo.
REM Replace the placeholders before running.
REM This file uses your currently configured AWS CLI profile and region.
REM Run: aws sts get-caller-identity before creating resources.
REM
REM Prerequisites: At least a VPC ID.

REM ---- EDIT THESE VALUES ----
set VPC_ID=REPLACE_WITH_VPC_ID

REM ---- AWS CLI COMMANDS ----
aws ec2 describe-vpcs --vpc-ids %VPC_ID% --output table
aws ec2 describe-subnets --filters Name=vpc-id,Values=%VPC_ID% --output table
aws ec2 describe-internet-gateways --filters Name=attachment.vpc-id,Values=%VPC_ID% --output table
aws ec2 describe-route-tables --filters Name=vpc-id,Values=%VPC_ID% --output table
aws ec2 describe-security-groups --filters Name=vpc-id,Values=%VPC_ID% --output table

echo.
echo Finished. Review all command output and save resource IDs for the next practical.
endlocal
