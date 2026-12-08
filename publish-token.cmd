@echo off
setlocal
title publish dsh-finance-review (token)
cd /d "D:\deepseek harness\workspace\plugins\dsh-finance-review"
set "PATH=D:\deepseek harness\tools\node;%PATH%"

echo ==========================================
echo  Paste the granular token (bypass 2FA)
echo  it is written to your own .npmrc only
echo ==========================================
set /p TOKEN=token: 
if "%TOKEN%"=="" goto :empty

call npm config set //registry.npmjs.org/:_authToken=%TOKEN%
echo.
echo ==========================================
echo  publishing ...
echo ==========================================
call npm publish --access public

echo.
echo ==========================================
echo  exit code: %errorlevel%
echo  done. press any key to close
echo ==========================================
pause
exit /b 0

:empty
echo no token entered.
pause
exit /b 1
