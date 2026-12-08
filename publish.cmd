@echo off
setlocal
title publish dsh-finance-review
cd /d "D:\deepseek harness\workspace\plugins\dsh-finance-review"
set "PATH=D:\deepseek harness\tools\node;D:\deepseek harness\tools\git\cmd;%PATH%"
set "HOME=C:\Users\26571"

echo ==========================================
echo  npm account:
call npm whoami
echo ==========================================
echo.
echo Enter the 6-digit code from your authenticator
echo (npm 2FA code, valid about 30 seconds)
echo.
set /p OTP=code: 

echo.
echo publishing with otp ...
call npm publish --access public --otp=%OTP%

echo.
echo ==========================================
echo  exit code: %errorlevel%
echo ==========================================
pause
