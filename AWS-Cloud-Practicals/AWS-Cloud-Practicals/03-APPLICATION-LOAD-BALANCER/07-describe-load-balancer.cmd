@echo off
setlocal
echo ==== Describe ALB ====
echo Purpose: Displays ALB details and DNS name.
echo.
REM Replace the placeholders before running.
REM This file uses your currently configured AWS CLI profile and region.
REM Run: aws sts get-caller-identity before creating resources.
REM
REM Prerequisites: ALB exists.

REM ---- EDIT THESE VALUES ----
set ALB_NAME=practical-web-alb

REM ---- AWS CLI COMMANDS ----
aws elbv2 describe-load-balancers --names %ALB_NAME% --query "LoadBalancers[0].[LoadBalancerName,DNSName,State.Code,Scheme]" --output table

REM ---- VERIFY ----
Copy DNSName and open it in a browser after targets become healthy.

echo.
echo Finished. Review all command output and save resource IDs for the next practical.
endlocal
