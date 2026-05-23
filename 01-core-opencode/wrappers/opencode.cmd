@ECHO off
GOTO start
:find_dp0
SET dp0=%~dp0
EXIT /b
:start
SETLOCAL
CALL :find_dp0
IF EXIST "E:\AI\opencode\localization\runtime\opencode-current.exe" (
  "E:\AI\opencode\localization\runtime\opencode-current.exe" %*
) ELSE IF EXIST "E:\AI\opencode\localization\runtime\opencode.exe" (
  "E:\AI\opencode\localization\runtime\opencode.exe" %*
) ELSE IF EXIST "%dp0%\node_modules\opencode-ai\node_modules\opencode-windows-x64-baseline\bin\opencode.exe" (
  "%dp0%\node_modules\opencode-ai\node_modules\opencode-windows-x64-baseline\bin\opencode.exe" %*
) ELSE IF EXIST "%dp0%\node_modules\opencode-ai\node_modules\opencode-windows-x64\bin\opencode.exe" (
  "%dp0%\node_modules\opencode-ai\node_modules\opencode-windows-x64\bin\opencode.exe" %*
) ELSE (
  "%dp0%\node_modules\opencode-ai\bin\opencode.exe" %*
)
