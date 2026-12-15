@echo off
setlocal
echo ==== Create target tracking scaling policy ====
echo Purpose: Creates a CPU target-tracking policy; Auto Scaling manages the CloudWatch alarms.
echo.
REM Replace the placeholders before running.
REM This file uses your currently configured AWS CLI profile and region.
REM Run: aws sts get-caller-identity before creating resources.
REM
REM Prerequisites: ASG exists; autoscaling:PutScalingPolicy permission.

REM ---- EDIT THESE VALUES ----
set ASG_NAME=REPLACE_WITH_ASG_NAME
set POLICY_NAME=cpu-target-tracking-50

REM ---- AWS CLI COMMANDS ----
aws autoscaling put-scaling-policy --auto-scaling-group-name %ASG_NAME% --policy-name %POLICY_NAME% --policy-type TargetTrackingScaling --target-tracking-configuration "PredefinedMetricSpecification={PredefinedMetricType=ASGAverageCPUUtilization},TargetValue=50.0"

REM ---- VERIFY ----
aws autoscaling describe-policies --auto-scaling-group-name %ASG_NAME% --output table

echo.
echo Finished. Review all command output and save resource IDs for the next practical.
endlocal
