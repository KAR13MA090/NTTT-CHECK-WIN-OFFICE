@setlocal EnableDelayedExpansion
@echo off
@cls
color 0B
title Check Activation Status [vbs]
set "SysPath=%Windir%\System32"
if exist "%Windir%\Sysnative\reg.exe" (set "SysPath=%Windir%\Sysnative")
set "Path=%SysPath%;%Windir%;%SysPath%\Wbem;%SysPath%\WindowsPowerShell\v1.0\"
set "_bit=64"
set "_wow=1"
if /i %PROCESSOR_ARCHITECTURE%==x86 (if not defined PROCESSOR_ARCHITEW6432 (
  set "_bit=32"
  set "_wow=0"
  )
)
set "_temp=%SystemRoot%\Temp"
set "line2============================="
set "line3=----------------------------"
set _sO16vbs=0
set _sO15vbs=0
if exist "%ProgramFiles%\Microsoft Office\Office15\ospp.vbs" (
  set _sO15vbs=1
) else if exist "%ProgramW6432%\Microsoft Office\Office15\ospp.vbs" (
  set _sO15vbs=1
) else if exist "%ProgramFiles(x86)%\Microsoft Office\Office15\ospp.vbs" (
  set _sO15vbs=1
)
powershell -NoProfile -EncodedCommand WwBDAG8AbgBzAG8AbABlAF0AOgA6AE8AdQB0AHAAdQB0AEUAbgBjAG8AZABpAG4AZwA9AFsAVABlAHgAdAAuAEUAbgBjAG8AZABpAG4AZwBdADoAOgBVAFQARgA4ADsAVwByAGkAdABlAC0ASABvAHMAdAAgACIAVCVQJVAlUCVQJVAlUCVQJVAlUCVQJVAlUCVQJVAlUCVQJVAlUCVQJVAlUCVQJVAlUCVQJVAlUCVQJVAlUCVQJVAlUCVQJVAlUCVQJVAlUCVQJVAlUCVQJVAlUCVQJVAlUCVQJVAlUCVQJVAlUCVQJVAlUCVQJVAlUCVQJVAlUCVQJVAlUCVQJVAlUCVQJVAlUCVQJVAlUCVQJVAlUCVXJSIAOwBXAHIAaQB0AGUALQBIAG8AcwB0ACAAIgBRJSAAIAAgACAAIAAgACAAIAAgACAAIAAgACAAIAAgACAAIAAgACAAIAAgACAAIAAgACAAIAAgACAAIAAgACAAIABXAGkAbgBkAG8AdwBzACAAUwB0AGEAdAB1AHMAIAAgACAAIAAgACAAIAAgACAAIAAgACAAIAAgACAAIAAgACAAIAAgACAAIAAgACAAIAAgACAAIAAgACAAIAAgAFElIgA7AFcAcgBpAHQAZQAtAEgAbwBzAHQAIAAiAFElIAAgACAAIAAgACAAIAAgACAAIAAgACAAIAAgACAAIAAgACAAIABUAE8ATwBMACAARABVAE8AQwAgAEwAQQBNACAAQgBPAEkAIABOAFQAVABUACAAeAAgAEcATwBDACAATgBIAEkATgAgAE0AVQAgAEQARQBOACAAIAAgACAAIAAgACAAIAAgACAAIAAgACAAIAAgACAAIAAgACAAUSUiADsAVwByAGkAdABlAC0ASABvAHMAdAAgACIAWiVQJVAlUCVQJVAlUCVQJVAlUCVQJVAlUCVQJVAlUCVQJVAlUCVQJVAlUCVQJVAlUCVQJVAlUCVQJVAlUCVQJVAlUCVQJVAlUCVQJVAlUCVQJVAlUCVQJVAlUCVQJVAlUCVQJVAlUCVQJVAlUCVQJVAlUCVQJVAlUCVQJVAlUCVQJVAlUCVQJVAlUCVQJVAlUCVQJVAlUCVQJVAlUCVdJSIA
copy /y %Windir%\System32\slmgr.vbs "!_temp!\slmgr.vbs" >nul 2>&1
cscript //nologo "!_temp!\slmgr.vbs" /dli || (echo Error executing slmgr.vbs&del /f /q "!_temp!\slmgr.vbs"&goto :casVend)
cscript //nologo "!_temp!\slmgr.vbs" /xpr
del /f /q "!_temp!\slmgr.vbs" >nul 2>&1
echo %line3%

:casVo16
set office=
for /f "skip=2 tokens=2*" %%a in ('"reg query HKLM\SOFTWARE\Microsoft\Office\16.0\Common\InstallRoot /v Path" 2^>nul') do (set "office=%%b")
if exist "!office!\ospp.vbs" (
set _sO16vbs=1
echo.
if %_sO15vbs% EQU 0 (
echo ╔══════════════════════════════════════════════════════════════════════════════╗
echo ║                         Office 2016 %_bit%-bit Status                        ║
echo ╚══════════════════════════════════════════════════════════════════════════════╝
) else (
echo ╔══════════════════════════════════════════════════════════════════════════════╗
echo ║                          Office 2013/2016 Status                             ║
echo ╚══════════════════════════════════════════════════════════════════════════════╝
)
cscript //nologo "!office!\ospp.vbs" /dstatus
)
if %_wow%==0 goto :casVo13
set office=
for /f "skip=2 tokens=2*" %%a in ('"reg query HKLM\SOFTWARE\Wow6432Node\Microsoft\Office\16.0\Common\InstallRoot /v Path" 2^>nul') do (set "office=%%b")
if exist "!office!\ospp.vbs" (
set _sO16vbs=1
echo.
if %_sO15vbs% EQU 0 (
echo ╔══════════════════════════════════════════════════════════════════════════════╗
echo ║                         Office 2016 32-bit Status                            ║
echo ╚══════════════════════════════════════════════════════════════════════════════╝
) else (
echo ╔══════════════════════════════════════════════════════════════════════════════╗
echo ║                          Office 2013/2016 Status                             ║
echo ╚══════════════════════════════════════════════════════════════════════════════╝
)
cscript //nologo "!office!\ospp.vbs" /dstatus
)

:casVo13
if %_sO16vbs% EQU 1 goto :casVo10
set office=
for /f "skip=2 tokens=2*" %%a in ('"reg query HKLM\SOFTWARE\Microsoft\Office\15.0\Common\InstallRoot /v Path" 2^>nul') do (set "office=%%b")
if exist "!office!\ospp.vbs" (
echo.
echo ╔══════════════════════════════════════════════════════════════════════════════╗
echo ║                         Office 2013 %_bit%-bit Status                        ║
echo ╚══════════════════════════════════════════════════════════════════════════════╝
cscript //nologo "!office!\ospp.vbs" /dstatus
)
if %_wow%==0 goto :casVo10
set office=
for /f "skip=2 tokens=2*" %%a in ('"reg query HKLM\SOFTWARE\Wow6432Node\Microsoft\Office\15.0\Common\InstallRoot /v Path" 2^>nul') do (set "office=%%b")
if exist "!office!\ospp.vbs" (
echo.
echo ╔══════════════════════════════════════════════════════════════════════════════╗
echo ║                         Office 2013 32-bit Status                            ║
echo ╚══════════════════════════════════════════════════════════════════════════════╝
cscript //nologo "!office!\ospp.vbs" /dstatus
)

:casVo10
set office=
for /f "skip=2 tokens=2*" %%a in ('"reg query HKLM\SOFTWARE\Microsoft\Office\14.0\Common\InstallRoot /v Path" 2^>nul') do (set "office=%%b")
if exist "!office!\ospp.vbs" (
echo.
echo ╔══════════════════════════════════════════════════════════════════════════════╗
echo ║                         Office 2010 %_bit%-bit Status                        ║
echo ╚══════════════════════════════════════════════════════════════════════════════╝
cscript //nologo "!office!\ospp.vbs" /dstatus
)
if %_wow%==0 goto :casVc16
set office=
for /f "skip=2 tokens=2*" %%a in ('"reg query HKLM\SOFTWARE\Wow6432Node\Microsoft\Office\14.0\Common\InstallRoot /v Path" 2^>nul') do (set "office=%%b")
if exist "!office!\ospp.vbs" (
echo.
echo ╔══════════════════════════════════════════════════════════════════════════════╗
echo ║                         Office 2010 32-bit Status                            ║
echo ╚══════════════════════════════════════════════════════════════════════════════╝
cscript //nologo "!office!\ospp.vbs" /dstatus
)

:casVc16
reg query HKLM\SOFTWARE\Microsoft\Office\ClickToRun /v InstallPath >nul 2>&1 || goto :casVc13
set office=
for /f "skip=2 tokens=2*" %%a in ('"reg query HKLM\SOFTWARE\Microsoft\Office\ClickToRun /v InstallPath" 2^>nul') do (set "office=%%b\Office16")
if exist "!office!\ospp.vbs" (
set _sO16vbs=1
echo.
if %_sO15vbs% EQU 0 (
echo ╔══════════════════════════════════════════════════════════════════════════════╗
echo ║                        Office 2016/2019 C2R Status                           ║
echo ╚══════════════════════════════════════════════════════════════════════════════╝
) else (
echo ╔══════════════════════════════════════════════════════════════════════════════╗
echo ║                       Office 2013/2016/2019 Status                           ║
echo ╚══════════════════════════════════════════════════════════════════════════════╝
)
cscript //nologo "!office!\ospp.vbs" /dstatus
)

:casVc13
if %_sO16vbs% EQU 1 goto :casVc10
reg query HKLM\SOFTWARE\Microsoft\Office\15.0\ClickToRun /v InstallPath >nul 2>&1 || goto :casVc10
set office=
if exist "%ProgramFiles%\Microsoft Office\Office15\ospp.vbs" (
  set "office=%ProgramFiles%\Microsoft Office\Office15"
) else if exist "%ProgramW6432%\Microsoft Office\Office15\ospp.vbs" (
  set "office=%ProgramW6432%\Microsoft Office\Office15"
) else if exist "%ProgramFiles(x86)%\Microsoft Office\Office15\ospp.vbs" (
  set "office=%ProgramFiles(x86)%\Microsoft Office\Office15"
)
if exist "!office!\ospp.vbs" (
echo.
echo ╔══════════════════════════════════════════════════════════════════════════════╗
echo ║                         Office 2013 C2R Status                               ║
echo ╚══════════════════════════════════════════════════════════════════════════════╝
cscript //nologo "!office!\ospp.vbs" /dstatus
)

:casVc10
reg query HKLM\SOFTWARE\Microsoft\Office\14.0\CVH /f Click2run /k >nul 2>&1 || goto :casVend
set office=
if exist "%ProgramFiles%\Microsoft Office\Office14\ospp.vbs" (
  set "office=%ProgramFiles%\Microsoft Office\Office14"
) else if exist "%ProgramW6432%\Microsoft Office\Office14\ospp.vbs" (
  set "office=%ProgramW6432%\Microsoft Office\Office14"
) else if exist "%ProgramFiles(x86)%\Microsoft Office\Office14\ospp.vbs" (
  set "office=%ProgramFiles(x86)%\Microsoft Office\Office14"
)
if exist "!office!\ospp.vbs" (
echo.
echo ╔══════════════════════════════════════════════════════════════════════════════╗
echo ║                         Office 2010 C2R Status                               ║
echo ╚══════════════════════════════════════════════════════════════════════════════╝
cscript //nologo "!office!\ospp.vbs" /dstatus
)

:casVend
echo.
powershell -NoProfile -EncodedCommand WwBDAG8AbgBzAG8AbABlAF0AOgA6AE8AdQB0AHAAdQB0AEUAbgBjAG8AZABpAG4AZwA9AFsAVABlAHgAdAAuAEUAbgBjAG8AZABpAG4AZwBdADoAOgBVAFQARgA4ADsAVwByAGkAdABlAC0ASABvAHMAdAAgACIAVCVQJVAlUCVQJVAlUCVQJVAlUCVQJVAlUCVQJVAlUCVQJVAlUCVQJVAlUCVQJVAlUCVQJVAlUCVQJVAlUCVQJVAlUCVQJVAlUCVQJVAlUCVQJVAlUCVQJVAlUCVQJVAlUCVQJVAlUCVQJVAlUCVQJVAlUCVQJVAlUCVQJVAlUCVQJVAlUCVQJVAlUCVQJVAlUCVQJVAlUCVQJVAlUCVXJSIAOwBXAHIAaQB0AGUALQBIAG8AcwB0ACAAIgBRJSAAIAAgACAAIAAgACAAIAAgACAAIAAgACAAIAAgACAAIAAgACAAVABPAE8ATAAgAEQAVQBPAEMAIABMAEEATQAgAEIATwBJACAATgBUAFQAVAAgAHgAIABHAE8AQwAgAE4ASABJAE4AIABNAFUAIABEAEUATgAgACAAIAAgACAAIAAgACAAIAAgACAAIAAgACAAIAAgACAAIAAgAFElIgA7AFcAcgBpAHQAZQAtAEgAbwBzAHQAIAAiAFolUCVQJVAlUCVQJVAlUCVQJVAlUCVQJVAlUCVQJVAlUCVQJVAlUCVQJVAlUCVQJVAlUCVQJVAlUCVQJVAlUCVQJVAlUCVQJVAlUCVQJVAlUCVQJVAlUCVQJVAlUCVQJVAlUCVQJVAlUCVQJVAlUCVQJVAlUCVQJVAlUCVQJVAlUCVQJVAlUCVQJVAlUCVQJVAlUCVQJVAlUCVQJVAlXSUiAA==
echo.
echo Press any key to exit.
pause >nul
exit /b