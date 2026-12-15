@echo off
setlocal
echo ==== Create security group ====
echo Purpose: Creates a security group in the VPC.
echo.
REM Replace the placeholders before running.
REM This file uses your currently configured AWS CLI profile and region.
REM Run: aws sts get-caller-identity before creating resources.
REM
REM Prerequisites: Existing VPC.

REM ---- EDIT THESE VALUES ----
set VPC_ID=REPLACE_WITH_VPC_ID
set SG_NAME=AWS-Practical-SG

REM ---- AWS CLI COMMANDS ----
aws ec2 create-security-group --group-name %SG_NAME% --description "AWS practical security group" --vpc-id %VPC_ID%

REM ---- VERIFY ----
aws ec2 describe-security-groups --filters Name=vpc-id,Values=%VPC_ID% --output table

echo.
echo Finished. Review all command output and save resource IDs for the next practical.
endlocal
