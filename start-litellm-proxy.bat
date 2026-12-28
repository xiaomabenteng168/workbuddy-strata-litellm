@echo off
chcp 65001 >nul
title LiteLLM Proxy - WorkBuddy/Strata Bridge

echo ========================================
echo   LiteLLM Proxy ????
echo   WorkBuddy + Strata ????
echo ========================================
echo.

REM ??????
set LITELLM_CONFIG=D:\StrataModels\litellm-config.yaml

REM ????????
netstat -ano | findstr ":4000" >nul
if %errorlevel% equ 0 (
    echo [??] ?? 4000 ????
    echo LiteLLM Proxy ???????
    echo.
    pause
    exit /b 1
)

REM ?? LiteLLM Proxy
echo ???? LiteLLM Proxy...
echo ?????%LITELLM_CONFIG%
echo ?????http://127.0.0.1:4000
echo.

"C:\Users\Administrator\AppData\Local\Programs\Python\Python313\Scripts\litellm.exe" --config "%LITELLM_CONFIG%" --host 127.0.0.1 --port 4000

pause
