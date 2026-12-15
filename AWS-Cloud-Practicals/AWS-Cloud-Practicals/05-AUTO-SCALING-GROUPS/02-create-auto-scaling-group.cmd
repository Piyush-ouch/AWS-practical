@echo off
setlocal
echo ==== Create Auto Scaling Group ====
echo Purpose: Creates an ASG using a launch template and two subnets.
echo.
REM Replace the placeholders before running.
REM This file uses your currently configured AWS CLI profile and region.
REM Run: aws sts get-caller-identity before creating resources.
REM
REM Prerequisites: Launch template exists; subnet IDs in same VPC; autoscaling:CreateAutoScalingGroup permission.

REM ---- EDIT THESE VALUES ----
set ASG_NAME=practical-web-asg
set LT_NAME=practical-web-template
set SUBNET_1=REPLACE_WITH_SUBNET_ID_A
set SUBNET_2=REPLACE_WITH_SUBNET_ID_B

REM ---- AWS CLI COMMANDS ----
aws autoscaling create-auto-scaling-group --auto-scaling-group-name %ASG_NAME% --launch-template LaunchTemplateName=%LT_NAME%,Version=$Latest --min-size 1 --max-size 3 --desired-capacity 2 --vpc-zone-identifier "%SUBNET_1%,%SUBNET_2%" --health-check-type EC2 --health-check-grace-period 180 --tags Key=Name,Value=Practical-ASG-Instance,PropagateAtLaunch=true

REM ---- VERIFY ----
aws autoscaling describe-auto-scaling-groups --auto-scaling-group-names %ASG_NAME% --output table

echo.
echo Finished. Review all command output and save resource IDs for the next practical.
endlocal
