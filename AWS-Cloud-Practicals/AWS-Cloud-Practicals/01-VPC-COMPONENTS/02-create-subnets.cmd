@echo off
setlocal
echo ==== Create subnet ====
echo Purpose: Creates one subnet. Run again with a different CIDR and AZ for a second subnet.
echo.
REM Replace the placeholders before running.
REM This file uses your currently configured AWS CLI profile and region.
REM Run: aws sts get-caller-identity before creating resources.
REM
REM Prerequisites: An existing VPC. CIDR must be inside the VPC range and must not overlap another subnet.

REM ---- EDIT THESE VALUES ----
set VPC_ID=REPLACE_WITH_VPC_ID
set SUBNET_CIDR=10.20.1.0/24
set AZ=ap-south-1a
set SUBNET_NAME=Public-Subnet-1

REM ---- AWS CLI COMMANDS ----
aws ec2 create-subnet --vpc-id %VPC_ID% --cidr-block %SUBNET_CIDR% --availability-zone %AZ% --tag-specifications "ResourceType=subnet,Tags=[{Key=Name,Value=%SUBNET_NAME%}]"
REM Copy the SubnetId from the output.
REM To auto-assign public IPv4 addresses on launch:
REM aws ec2 modify-subnet-attribute --subnet-id <SUBNET_ID> --map-public-ip-on-launch

REM ---- VERIFY ----
aws ec2 describe-subnets --filters Name=vpc-id,Values=%VPC_ID% --output table

echo.
echo Finished. Review all command output and save resource IDs for the next practical.
endlocal
