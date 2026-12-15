@echo off
setlocal
echo ==== Move object ====
echo Purpose: Moves an object by copying then deleting the source. Verify destination first.
echo.
REM Replace the placeholders before running.
REM This file uses your currently configured AWS CLI profile and region.
REM Run: aws sts get-caller-identity before creating resources.
REM
REM Prerequisites: Source and destination permissions; this operation deletes the source after copying.
REM WARNING: Move deletes the original object after a successful copy.

REM ---- EDIT THESE VALUES ----
set SOURCE_BUCKET=REPLACE_WITH_SOURCE_BUCKET
set SOURCE_KEY=REPLACE_WITH_SOURCE_KEY
set DEST_BUCKET=REPLACE_WITH_DESTINATION_BUCKET
set DEST_KEY=REPLACE_WITH_DESTINATION_KEY

REM ---- AWS CLI COMMANDS ----
aws s3 mv s3://%SOURCE_BUCKET%/%SOURCE_KEY% s3://%DEST_BUCKET%/%DEST_KEY%

REM ---- VERIFY ----
aws s3 ls s3://%DEST_BUCKET%/%DEST_KEY%

echo.
echo Finished. Review all command output and save resource IDs for the next practical.
endlocal
