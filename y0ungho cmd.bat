@echo off
chcp 65001 >nul
title CMD - by y0ungho

:: ─────────────────────────────────────────
::  Admin check
:: ─────────────────────────────────────────
net session >nul 2>&1
if %errorlevel% == 0 goto :boot

set "_self=%~f0"
powershell -NoProfile -Command "Start-Process cmd.exe -ArgumentList '/k \"%_self%\"' -Verb RunAs"
exit /b

:: ─────────────────────────────────────────
::  Boot sequence
:: ─────────────────────────────────────────
:boot
mode con: cols=120 lines=45

powershell -Command ^
  "$host.UI.RawUI.BackgroundColor = 'Black'; Clear-Host; " ^
  "$e = [char]27; " ^
  "Write-Host ''; " ^
  "Write-Host ('  ' + $e + '[38;2;182;192;197m[SYSTEM]' + $e + '[0m  Initializing CMD - by y0ungho ...') -NoNewline; Start-Sleep -Milliseconds 800; Write-Host ''; " ^
  "Write-Host ('  ' + $e + '[38;2;182;192;197m[SYSTEM]' + $e + '[0m  Loading modules ...') -NoNewline; Start-Sleep -Milliseconds 700; Write-Host ''; " ^
  "Write-Host ('  ' + $e + '[38;2;182;192;197m[SYSTEM]' + $e + '[0m  Verifying admin privileges ... ' + $e + '[38;2;80;200;120mOK' + $e + '[0m'); Start-Sleep -Milliseconds 600; " ^
  "Write-Host ('  ' + $e + '[38;2;182;192;197m[SYSTEM]' + $e + '[0m  All systems online.' + $e + '[0m'); Start-Sleep -Milliseconds 900; "

cls

:: ─────────────────────────────────────────
::  Header
:: ─────────────────────────────────────────
:header
cls
powershell -NoProfile -Command ^
  "$e=[char]27; " ^
  "Write-Host ''; " ^
  "Write-Host ($e + '[38;2;177;192;197m' + ([string][char]9552)*116 + $e + '[0m'); " ^
  "Write-Host ''; " ^
  "Write-Host ($e + '[38;2;17;45;96m  __  __  ______  __  __  ______  ______  __  __  ______   ' + $e + '[0m'); " ^
  "Write-Host ($e + '[38;2;45;80;140m /\ \_\ \/\  __ \/\ \/\ \/\  ___ \/\  ___\/\ \_\ \/\  __ \  ' + $e + '[0m'); " ^
  "Write-Host ($e + '[38;2;80;120;170m \ \____ \ \ \/\ \ \ \_\ \ \ \_/\ \ \ \__ \ \  __ \ \ \/\ \ ' + $e + '[0m'); " ^
  "Write-Host ($e + '[38;2;130;160;190m  \/\_____\ \_____\ \_____\ \_\\ \_\ \_____\ \_\ \_\ \_____\ ' + $e + '[0m'); " ^
  "Write-Host ($e + '[38;2;182;192;197m   \/_____/\/_____/\/_____/\/_/ \/_/\/_____/\/_/\/_/\/_____/ ' + $e + '[0m'); " ^
  "Write-Host ''; " ^
  "Write-Host ($e + '[38;2;17;45;96m+' + ([string][char]9472*114) + '+' + $e + '[0m'); " ^
  "Write-Host ('  ' + $e + '[38;2;100;130;160m HOST ' + $e + '[38;2;182;192;197m' + $env:COMPUTERNAME + '   ' + $e + '[38;2;100;130;160m| USER ' + $e + '[38;2;182;192;197m' + $env:USERNAME + '   ' + $e + '[38;2;100;130;160m| ADMIN ' + $e + '[38;2;80;200;120mOK   ' + $e + '[38;2;100;130;160m| ' + $e + '[38;2;182;192;197m' + (Get-Date -Format 'dd.MM.yyyy  HH:mm:ss') + $e + '[0m'); " ^
  "Write-Host ($e + '[38;2;17;45;96m+' + ([string][char]9472*114) + '+' + $e + '[0m'); " ^
  "Write-Host ''; "

:: ─────────────────────────────────────────
::  Input prompt
:: ─────────────────────────────────────────
:input
powershell -NoProfile -Command ^
  "$e=[char]27; " ^
  "Write-Host ('  ' + $e + '[38;2;80;140;200m' + $env:USERNAME + $e + '[38;2;100;130;160m@' + $e + '[38;2;182;192;197m' + $env:COMPUTERNAME + '  ' + $e + '[38;2;17;45;96m::  ' + $e + '[38;2;182;192;197m' + (Get-Location) + $e + '[0m'); " ^
  "Write-Host ('  ' + $e + '[38;2;80;140;200m' + [char]62 + $e + '[0m  ') -NoNewline; "

set "cmd="
set /p "cmd= "
echo.

if not defined cmd goto :input

:: ─────────────────────────────────────────
::  Built-in commands
:: ─────────────────────────────────────────
if /i "%cmd%"=="bye"     goto :bye
if /i "%cmd%"=="exit"    goto :bye
if /i "%cmd%"=="quit"    goto :bye
if /i "%cmd%"=="clear"   goto :header
if /i "%cmd%"=="cls"     goto :header
if /i "%cmd%"=="help"    goto :help
if /i "%cmd%"=="sysinfo" goto :sysinfo
if /i "%cmd%"=="ip"      goto :ipinfo

:: ─────────────────────────────────────────
::  Native Command Execution Engine
:: ─────────────────────────────────────────
set "_start2=%cmd:~0,2%"
if /i "%_start2%"=="cd" goto :do_native
if "%cmd:~1,1%"==":" if "%cmd:~2,1%"=="" goto :do_native
if "%cmd:~1,1%"==":" if "%cmd:~2,1%"==" " goto :do_native

cmd /c %cmd%
set "_ec=%errorlevel%"
goto :check_error

:do_native
%cmd%
set "_ec=%errorlevel%"

:check_error
if %_ec% neq 0 (
    powershell -NoProfile -Command "$e=[char]27; Write-Host ('  ' + $e + '[38;2;200;80;80m[ERROR]  Command exited with code %_ec%' + $e + '[0m')"
)
echo.
goto :input

:: ─────────────────────────────────────────
::  HELP
:: ─────────────────────────────────────────
:help
powershell -NoProfile -Command ^
  "$e=[char]27; " ^
  "Write-Host ''; " ^
  "Write-Host ($e + '[38;2;17;45;96m+' + ([string][char]9472*67) + '+' + $e + '[0m'); " ^
  "Write-Host ($e + '[38;2;17;45;96m|' + $e + '[38;2;182;192;197m         CMD - by y0ungho  |  COMMAND REFERENCE                     ' + $e + '[38;2;17;45;96m|' + $e + '[0m'); " ^
  "Write-Host ($e + '[38;2;17;45;96m+' + ([string][char]9472*67) + '+' + $e + '[0m'); " ^
  "Write-Host ''; " ^
  "Write-Host ($e + '[38;2;100;130;160m  BUILT-IN' + $e + '[0m'); " ^
  "Write-Host ($e + '[38;2;80;140;200m   help          ' + $e + '[38;2;182;192;197mShow this reference' + $e + '[0m'); " ^
  "Write-Host ($e + '[38;2;80;140;200m   clear / cls   ' + $e + '[38;2;182;192;197mClear screen and redraw header' + $e + '[0m'); " ^
  "Write-Host ($e + '[38;2;80;140;200m   exit / quit / bye ' + $e + '[38;2;182;192;197mClose the console' + $e + '[0m'); " ^
  "Write-Host ($e + '[38;2;80;140;200m   sysinfo       ' + $e + '[38;2;182;192;197mCPU / RAM / OS info' + $e + '[0m'); " ^
  "Write-Host ($e + '[38;2;80;140;200m   ip            ' + $e + '[38;2;182;192;197mNetwork / IP information' + $e + '[0m'); " ^
  "Write-Host ''; "
goto :input

:: ─────────────────────────────────────────
::  SYSINFO
:: ─────────────────────────────────────────
:sysinfo
powershell -NoProfile -Command ^
  "$e=[char]27; " ^
  "Write-Host ''; " ^
  "Write-Host ($e + '[38;2;17;45;96m+' + ([string][char]9472*43) + '+' + $e + '[0m'); " ^
  "Write-Host ($e + '[38;2;17;45;96m|' + $e + '[38;2;182;192;197m        SYSTEM INFORMATION              ' + $e + '[38;2;17;45;96m|' + $e + '[0m'); " ^
  "Write-Host ($e + '[38;2;17;45;96m+' + ([string][char]9472*43) + '+' + $e + '[0m'); " ^
  "Write-Host ''; " ^
  "$os = (Get-CimInstance Win32_OperatingSystem); " ^
  "$cpu = (Get-CimInstance Win32_Processor); " ^
  "$ramTotal = [math]::Round($os.TotalVisibleMemorySize/1MB,1); " ^
  "$ramFree  = [math]::Round($os.FreePhysicalMemory/1MB,1); " ^
  "$ramUsed  = [math]::Round($ramTotal-$ramFree,1); " ^
  "$uptime   = (Get-Date) - $os.LastBootUpTime; " ^
  "Write-Host ('  ' + $e + '[38;2;100;130;160m  OS     ' + $e + '[38;2;182;192;197m' + $os.Caption + ' ' + $os.OSArchitecture + $e + '[0m'); " ^
  "Write-Host ('  ' + $e + '[38;2;100;130;160m  BUILD  ' + $e + '[38;2;182;192;197m' + $os.BuildNumber + $e + '[0m'); " ^
  "Write-Host ('  ' + $e + '[38;2;100;130;160m  CPU    ' + $e + '[38;2;182;192;197m' + $cpu.Name.Trim() + $e + '[0m'); " ^
  "Write-Host ('  ' + $e + '[38;2;100;130;160m  CORES  ' + $e + '[38;2;182;192;197m' + $cpu.NumberOfCores + ' cores / ' + $cpu.NumberOfLogicalProcessors + ' threads' + $e + '[0m'); " ^
  "Write-Host ('  ' + $e + '[38;2;100;130;160m  RAM    ' + $e + '[38;2;182;192;197m' + $ramUsed + ' GB used / ' + $ramTotal + ' GB total' + $e + '[0m'); " ^
  "Write-Host ('  ' + $e + '[38;2;100;130;160m  UPTIME ' + $e + '[38;2;182;192;197m' + $uptime.Days + 'd ' + $uptime.Hours + 'h ' + $uptime.Minutes + 'm' + $e + '[0m'); " ^
  "Write-Host ''; "
goto :input

:: ─────────────────────────────────────────
::  IP INFO
:: ─────────────────────────────────────────
:ipinfo
powershell -NoProfile -Command ^
  "$e=[char]27; " ^
  "Write-Host ''; " ^
  "Write-Host ($e + '[38;2;17;45;96m+' + ([string][char]9472*43) + '+' + $e + '[0m'); " ^
  "Write-Host ($e + '[38;2;17;45;96m|' + $e + '[38;2;182;192;197m        NETWORK INFORMATION             ' + $e + '[38;2;17;45;96m|' + $e + '[0m'); " ^
  "Write-Host ($e + '[38;2;17;45;96m+' + ([string][char]9472*43) + '+' + $e + '[0m'); " ^
  "Write-Host ''; " ^
  "Get-NetIPAddress | Where-Object {$_.AddressFamily -in ''IPv4'',''IPv6'' -and $_.IPAddress -notmatch ''^(127|::1|fe80)''} | ForEach-Object { Write-Host ('  ' + $e + '[38;2;100;130;160m  ' + $_.InterfaceAlias.PadRight(30) + $e + '[38;2;182;192;197m ' + $_.AddressFamily + '  ' + $_.IPAddress + $e + '[0m') }; " ^
  "Write-Host ''; " ^
  "$gw = (Get-NetRoute -DestinationPrefix ''0.0.0.0/0'' -ErrorAction SilentlyContinue | Select-Object -First 1).NextHop; " ^
  "if($gw){ Write-Host ('  ' + $e + '[38;2;100;130;160m  Gateway' + $e + '[38;2;182;192;197m                                       ' + $gw + $e + '[0m') }; " ^
  "Write-Host ''; "
goto :input

:: ─────────────────────────────────────────
::  BYE
:: ─────────────────────────────────────────
:bye
powershell -NoProfile -Command ^
  "$e=[char]27; " ^
  "Write-Host ''; " ^
  "Write-Host ('  ' + $e + '[38;2;182;192;197m[SESSION]  See you later, y0ungho!' + $e + '[0m'); " ^
  "Start-Sleep -Seconds 1.5; "
exit