@echo off
title Clean Windows + Office Activation
color 0A

powershell -NoProfile -EncodedCommand WwBDAG8AbgBzAG8AbABlAF0AOgA6AE8AdQB0AHAAdQB0AEUAbgBjAG8AZABpAG4AZwA9AFsAVABlAHgAdAAuAEUAbgBjAG8AZABpAG4AZwBdADoAOgBVAFQARgA4ADsAVwByAGkAdABlAC0ASABvAHMAdAAgACIAVCVQJVAlUCVQJVAlUCVQJVAlUCVQJVAlUCVQJVAlUCVQJVAlUCVQJVAlUCVQJVAlUCVQJVAlUCVQJVAlUCVQJVAlUCVQJVAlUCVQJVAlUCVQJVAlUCVQJVAlUCVQJVAlUCVQJVAlUCVQJVAlUCVQJVAlUCVQJVAlUCVQJVAlUCVQJVAlUCVQJVAlUCVQJVAlUCVQJVAlUCVQJVAlUCVXJSIAOwBXAHIAaQB0AGUALQBIAG8AcwB0ACAAIgBRJSAAIAAgACAAIAAgACAAIAAgACAAIAAgACAAIAAgACAAIAAgACAAIAAgACAAIAAgAEMATABFAEEATgAgAFcASQBOAEQATwBXAFMAIAArACAATwBGAEYASQBDAEUAIABMAEkAQwBFAE4AUwBFACAAIAAgACAAIAAgACAAIAAgACAAIAAgACAAIAAgACAAIAAgACAAIAAgACAAIAAgAFElIgA7AFcAcgBpAHQAZQAtAEgAbwBzAHQAIAAiAFElIAAgACAAIAAgACAAIAAgACAAIAAgACAAIAAgACAAIAAgACAAIABUAE8ATwBMACAARABVAE8AQwAgAEwAQQBNACAAQgBPAEkAIABOAFQAVABUACAAeAAgAEcATwBDACAATgBIAEkATgAgAE0AVQAgAEQARQBOACAAIAAgACAAIAAgACAAIAAgACAAIAAgACAAIAAgACAAIAAgACAAUSUiADsAVwByAGkAdABlAC0ASABvAHMAdAAgACIAWiVQJVAlUCVQJVAlUCVQJVAlUCVQJVAlUCVQJVAlUCVQJVAlUCVQJVAlUCVQJVAlUCVQJVAlUCVQJVAlUCVQJVAlUCVQJVAlUCVQJVAlUCVQJVAlUCVQJVAlUCVQJVAlUCVQJVAlUCVQJVAlUCVQJVAlUCVQJVAlUCVQJVAlUCVQJVAlUCVQJVAlUCVQJVAlUCVQJVAlUCVQJVAlUCVdJSIA
echo.

:: Close Office apps
taskkill /f /im winword.exe >nul 2>&1
taskkill /f /im excel.exe >nul 2>&1
taskkill /f /im powerpnt.exe >nul 2>&1
taskkill /f /im outlook.exe >nul 2>&1

echo [1/7] Cleaning Windows license...

cscript //B //nologo %windir%\system32\slmgr.vbs /upk >nul 2>&1
cscript //B //nologo %windir%\system32\slmgr.vbs /cpky >nul 2>&1

echo Done.
echo.

echo [2/7] Detecting Office installation...

set OSPP=

if exist "%ProgramFiles%\Microsoft Office\Office16\ospp.vbs" set OSPP=%ProgramFiles%\Microsoft Office\Office16
if exist "%ProgramFiles(x86)%\Microsoft Office\Office16\ospp.vbs" set OSPP=%ProgramFiles(x86)%\Microsoft Office\Office16

if exist "%ProgramFiles%\Microsoft Office\Office15\ospp.vbs" set OSPP=%ProgramFiles%\Microsoft Office\Office15
if exist "%ProgramFiles(x86)%\Microsoft Office\Office15\ospp.vbs" set OSPP=%ProgramFiles(x86)%\Microsoft Office\Office15

if exist "%ProgramFiles%\Microsoft Office\Office14\ospp.vbs" set OSPP=%ProgramFiles%\Microsoft Office\Office14
if exist "%ProgramFiles(x86)%\Microsoft Office\Office14\ospp.vbs" set OSPP=%ProgramFiles(x86)%\Microsoft Office\Office14

if not "%OSPP%"=="" (

cd /d "%OSPP%"

echo Office found: %OSPP%
echo.

echo [3/7] Removing Office KMS host...
cscript //B //nologo ospp.vbs /remhst >nul 2>&1

echo.
echo [4/7] Removing Office product keys...

for /f "tokens=8 delims= " %%a in ('cscript //nologo ospp.vbs /dstatus ^| findstr /i "Last 5 characters"') do (
echo Removing key %%a
cscript //B //nologo ospp.vbs /unpkey:%%a >nul 2>&1
)

) else (
echo Office installation not found.
)

echo.
echo [5/7] Removing activation tasks...

schtasks /delete /tn "Activation-Renewal" /f >nul 2>&1
schtasks /delete /tn "Online_KMS_Activation_Script-Renewal" /f >nul 2>&1
schtasks /delete /tn "Activation-Run_Once" /f >nul 2>&1
schtasks /delete /tn "AutoKMS" /f >nul 2>&1
schtasks /delete /tn "KMS_VL_ALL" /f >nul 2>&1
schtasks /delete /tn "Office Automatic Updates 2.0" /f >nul 2>&1

echo Done.
echo.

echo [6/7] Removing activation folders/files...

takeown /f "C:\ProgramData\Activation-Renewal" /r /d y >nul 2>&1
icacls "C:\ProgramData\Activation-Renewal" /grant administrators:F /t >nul 2>&1
takeown /f "C:\ProgramData\Online_KMS_Activation" /r /d y >nul 2>&1
icacls "C:\ProgramData\Online_KMS_Activation" /grant administrators:F /t >nul 2>&1

rmdir /s /q "C:\ProgramData\Activation-Renewal"
rmdir /s /q "C:\ProgramData\Online_KMS_Activation"


echo Done.
echo.

echo [7/7] Resetting licensing state...
cscript //B //nologo %windir%\system32\slmgr.vbs /rearm >nul 2>&1

echo.
powershell -NoProfile -EncodedCommand WwBDAG8AbgBzAG8AbABlAF0AOgA6AE8AdQB0AHAAdQB0AEUAbgBjAG8AZABpAG4AZwA9AFsAVABlAHgAdAAuAEUAbgBjAG8AZABpAG4AZwBdADoAOgBVAFQARgA4ADsAVwByAGkAdABlAC0ASABvAHMAdAAgACIAVCVQJVAlUCVQJVAlUCVQJVAlUCVQJVAlUCVQJVAlUCVQJVAlUCVQJVAlUCVQJVAlUCVQJVAlUCVQJVAlUCVQJVAlUCVQJVAlUCVQJVAlUCVQJVAlUCVQJVAlUCVQJVAlUCVQJVAlUCVQJVAlUCVQJVAlUCVQJVAlUCVQJVAlUCVQJVAlUCVQJVAlUCVQJVAlUCVQJVAlUCVQJVAlUCVXJSIAOwBXAHIAaQB0AGUALQBIAG8AcwB0ACAAIgBRJSAAIAAgACAAIAAgACAAIAAgACAAIAAgACAAIAAgACAAIAAgACAAIAAgAEMAbABlAGEAbgB1AHAAIABjAG8AbQBwAGwAZQB0AGUAZAAgAHMAdQBjAGMAZQBzAHMAZgB1AGwAbAB5AC4AIAAgACAAIAAgACAAIAAgACAAIAAgACAAIAAgACAAIAAgACAAIAAgACAAIAAgACAAIAAgAFElIgA7AFcAcgBpAHQAZQAtAEgAbwBzAHQAIAAiAFElIAAgACAAIAAgACAAIAAgACAAIAAgACAAIAAgACAAIAAgACAAIABTAHkAcwB0AGUAbQAgAHcAaQBsAGwAIAByAGUAcwB0AGEAcgB0ACAAaQBuACAAMQA1ACAAcwBlAGMAbwBuAGQAcwAuAC4ALgAgACAAIAAgACAAIAAgACAAIAAgACAAIAAgACAAIAAgACAAIAAgACAAIAAgACAAUSUiADsAVwByAGkAdABlAC0ASABvAHMAdAAgACIAUSUgACAAIAAgACAAIAAgACAAIAAgACAAIAAgACAAIAAgACAAIAAgAFQATwBPAEwAIABEAFUATwBDACAATABBAE0AIABCAE8ASQAgAE4AVABUAFQAIAB4ACAARwBPAEMAIABOAEgASQBOACAATQBVACAARABFAE4AIAAgACAAIAAgACAAIAAgACAAIAAgACAAIAAgACAAIAAgACAAIABRJSIAOwBXAHIAaQB0AGUALQBIAG8AcwB0ACAAIgBaJVAlUCVQJVAlUCVQJVAlUCVQJVAlUCVQJVAlUCVQJVAlUCVQJVAlUCVQJVAlUCVQJVAlUCVQJVAlUCVQJVAlUCVQJVAlUCVQJVAlUCVQJVAlUCVQJVAlUCVQJVAlUCVQJVAlUCVQJVAlUCVQJVAlUCVQJVAlUCVQJVAlUCVQJVAlUCVQJVAlUCVQJVAlUCVQJVAlUCVQJVAlUCVQJV0lIgA=

timeout /t 15 >nul
shutdown /r /t 0