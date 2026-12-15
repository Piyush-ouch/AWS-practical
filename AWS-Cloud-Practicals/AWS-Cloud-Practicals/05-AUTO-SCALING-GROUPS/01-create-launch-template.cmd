@echo off
setlocal
echo ==== Create launch template ====
echo Purpose: Creates a launch template with an AMI, instance type and security group.
echo.
REM Replace the placeholders before running.
REM This file uses your currently configured AWS CLI profile and region.
REM Run: aws sts get-caller-identity before creating resources.
REM
REM Prerequisites: Valid AMI in the selected region; EC2 security group; ec2:CreateLaunchTemplate permission.

REM ---- EDIT THESE VALUES ----
set LT_NAME=practical-web-template
set AMI_ID=REPLACE_WITH_AMI_ID
set INSTANCE_TYPE=t2.micro
set SG_ID=REPLACE_WITH_SECURITY_GROUP_ID

REM ---- AWS CLI COMMANDS ----
aws ec2 create-launch-template --launch-template-name %LT_NAME% --version-description "AWS practical version 1" --launch-template-data "ImageId=%AMI_ID%,InstanceType=%INSTANCE_TYPE%,SecurityGroupIds=[%SG_ID%]"

REM ---- VERIFY ----
aws ec2 describe-launch-templates --launch-template-names %LT_NAME% --output table

echo.
echo Finished. Review all command output and save resource IDs for the next practical.
endlocal
