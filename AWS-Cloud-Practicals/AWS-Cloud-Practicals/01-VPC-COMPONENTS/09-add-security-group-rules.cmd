@echo off
setlocal
echo ==== Add security group ingress rules ====
echo Purpose: Allows SSH only from your own public IP and HTTP from the internet. Change the SSH CIDR.
echo.
REM Replace the placeholders before running.
REM This file uses your currently configured AWS CLI profile and region.
REM Run: aws sts get-caller-identity before creating resources.
REM
REM Prerequisites: Existing security group. Do not expose SSH to 0.0.0.0/0 in a real environment.
REM WARNING: Restrict SSH to your current public IP (/32). HTTP 0.0.0.0/0 is appropriate only for a public web server demo.

REM ---- EDIT THESE VALUES ----
set SG_ID=REPLACE_WITH_SECURITY_GROUP_ID
set MY_PUBLIC_IP_CIDR=<YOUR_PUBLIC_IP>/32

REM ---- AWS CLI COMMANDS ----
aws ec2 authorize-security-group-ingress --group-id %SG_ID% --protocol tcp --port 22 --cidr %MY_PUBLIC_IP_CIDR%
aws ec2 authorize-security-group-ingress --group-id %SG_ID% --protocol tcp --port 80 --cidr 0.0.0.0/0

REM ---- VERIFY ----
aws ec2 describe-security-groups --group-ids %SG_ID% --output table

echo.
echo Finished. Review all command output and save resource IDs for the next practical.
endlocal
