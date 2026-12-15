@echo off
setlocal
echo ==== Create CloudWatch alarm (optional) ====
echo Purpose: Creates a CPU alarm for observation. This is optional when using target tracking because target tracking creates and manages its own alarms.
echo.
REM Replace the placeholders before running.
REM This file uses your currently configured AWS CLI profile and region.
REM Run: aws sts get-caller-identity before creating resources.
REM
REM Prerequisites: Valid EC2 instance ID; cloudwatch:PutMetricAlarm permission.
REM WARNING: Replace SNS topic ARN with a real topic ARN. Omit --alarm-actions if you only want an alarm without notifications.

REM ---- EDIT THESE VALUES ----
set ALARM_NAME=practical-high-cpu
set INSTANCE_ID=REPLACE_WITH_INSTANCE_ID

REM ---- AWS CLI COMMANDS ----
aws cloudwatch put-metric-alarm --alarm-name %ALARM_NAME% --namespace AWS/EC2 --metric-name CPUUtilization --dimensions Name=InstanceId,Value=%INSTANCE_ID% --statistic Average --period 300 --threshold 70 --comparison-operator GreaterThanThreshold --evaluation-periods 2 --alarm-actions REPLACE_WITH_SNS_TOPIC_ARN

REM ---- VERIFY ----
aws cloudwatch describe-alarms --alarm-names %ALARM_NAME% --output table

echo.
echo Finished. Review all command output and save resource IDs for the next practical.
endlocal
