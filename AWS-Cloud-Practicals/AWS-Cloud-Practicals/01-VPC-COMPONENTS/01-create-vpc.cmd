@echo off
setlocal
echo ==== Create VPC ====
echo Purpose: Creates a VPC with DNS support and DNS hostnames enabled.
echo.
REM Replace the placeholders before running.
REM This file uses your currently configured AWS CLI profile and region.
REM Run: aws sts get-caller-identity before creating resources.
REM
REM Prerequisites: AWS credentials with ec2:CreateVpc, ec2:ModifyVpcAttribute and describe permissions.

REM ---- EDIT THESE VALUES ----
set REGION=ap-south-1
set VPC_CIDR=10.20.0.0/16
set VPC_NAME=AWS-Practical-VPC

REM ---- AWS CLI COMMANDS ----
aws ec2 create-vpc --cidr-block %VPC_CIDR% --tag-specifications "ResourceType=vpc,Tags=[{Key=Name,Value=%VPC_NAME%}]"
REM Copy the VpcId from the output and use it below:
REM aws ec2 modify-vpc-attribute --vpc-id <VPC_ID> --enable-dns-support
REM aws ec2 modify-vpc-attribute --vpc-id <VPC_ID> --enable-dns-hostnames

REM ---- VERIFY ----
aws ec2 describe-vpcs --filters Name=tag:Name,Values=%VPC_NAME% --output table

echo.
echo Finished. Review all command output and save resource IDs for the next practical.
endlocal
