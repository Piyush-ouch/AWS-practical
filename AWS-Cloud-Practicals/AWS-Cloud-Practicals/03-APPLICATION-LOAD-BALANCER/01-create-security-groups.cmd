@echo off
setlocal
echo ==== Create ALB security group ====
echo Purpose: Creates a security group for the public ALB and allows inbound HTTP.
echo.
REM Replace the placeholders before running.
REM This file uses your currently configured AWS CLI profile and region.
REM Run: aws sts get-caller-identity before creating resources.
REM
REM Prerequisites: VPC exists. Use separate security group for target instances; allow target port from ALB SG only.

REM ---- EDIT THESE VALUES ----
set VPC_ID=REPLACE_WITH_VPC_ID
set ALB_SG_NAME=ALB-Public-SG

REM ---- AWS CLI COMMANDS ----
aws ec2 create-security-group --group-name %ALB_SG_NAME% --description "ALB public HTTP security group" --vpc-id %VPC_ID%
REM Copy GroupId, then add HTTP rule:
REM aws ec2 authorize-security-group-ingress --group-id <ALB_SG_ID> --protocol tcp --port 80 --cidr 0.0.0.0/0

REM ---- VERIFY ----
aws ec2 describe-security-groups --filters Name=vpc-id,Values=%VPC_ID% --output table

echo.
echo Finished. Review all command output and save resource IDs for the next practical.
endlocal
