@echo off
setlocal
title approve dsh-finance-review 1.0.0
cd /d "D:\deepseek harness\workspace\plugins\dsh-finance-review"
set "PATH=D:\deepseek harness\tools\node;%PATH%"

echo ==========================================
echo  Approving staged package 1.0.0
echo  A URL will appear below - open it in the
echo  browser and confirm with your security key.
echo ==========================================
echo.

node "D:\deepseek harness\tools\npm\node_modules\npm\bin\npm-cli.js" stage approve d53b2be7-2513-4d58-8e71-64d87085e6d0

echo.
echo ==========================================
echo  exit code: %errorlevel%
echo ==========================================
pause
