@echo off
setlocal
echo ==== Cleanup VPC ====
echo Purpose: Example cleanup commands. Run one at a time after terminating instances and deleting dependent resources.
echo.
REM Replace the placeholders before running.
REM This file uses your currently configured AWS CLI profile and region.
REM Run: aws sts get-caller-identity before creating resources.
REM
REM Prerequisites: Verify that no production resources use these IDs. Disassociate routes and delete dependent resources first.
REM WARNING: Cleanup commands are commented out intentionally. Remove REM only after verifying IDs and dependencies.

REM ---- EDIT THESE VALUES ----
set VPC_ID=REPLACE_WITH_VPC_ID
set IGW_ID=REPLACE_WITH_IGW_ID
set RT_ID=REPLACE_WITH_ROUTE_TABLE_ID
set SG_ID=REPLACE_WITH_SECURITY_GROUP_ID
set SUBNET_ID=REPLACE_WITH_SUBNET_ID

REM ---- AWS CLI COMMANDS ----
REM Remove custom ingress rules first if needed:
REM aws ec2 revoke-security-group-ingress --group-id %SG_ID% --protocol tcp --port 22 --cidr <YOUR_PUBLIC_IP>/32
REM aws ec2 revoke-security-group-ingress --group-id %SG_ID% --protocol tcp --port 80 --cidr 0.0.0.0/0
REM Delete security group after all ENIs/instances are gone:
REM aws ec2 delete-security-group --group-id %SG_ID%
REM Disassociate route table using its AssociationId, then:
REM aws ec2 delete-route-table --route-table-id %RT_ID%
REM Detach and delete IGW:
REM aws ec2 detach-internet-gateway --internet-gateway-id %IGW_ID% --vpc-id %VPC_ID%
REM aws ec2 delete-internet-gateway --internet-gateway-id %IGW_ID%
REM Delete subnet(s), repeat for each:
REM aws ec2 delete-subnet --subnet-id %SUBNET_ID%
REM Finally:
REM aws ec2 delete-vpc --vpc-id %VPC_ID%

echo.
echo Finished. Review all command output and save resource IDs for the next practical.
endlocal
