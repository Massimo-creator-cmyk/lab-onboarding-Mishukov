@echo off
chcp 65001 >nul
setlocal EnableDelayedExpansion

REM ============================================================
REM Практическая работа: Диагностика клиентского компьютера
REM Выполнил: Мишуков Матвей Юрьевич
REM Дата: 10.12.2026
REM ============================================================

set "REPORT=%~dp0pc_report.txt"

REM Очищаем старый отчёт
if exist "%REPORT%" del "%REPORT%"

echo ============================================================
echo              ДИАГНОСТИКА КОМПЬЮТЕРА
echo ============================================================
echo.
echo ============================================================>> "%REPORT%"
echo              ДИАГНОСТИКА КОМПЬЮТЕРА>> "%REPORT%"
echo ============================================================>> "%REPORT%"
echo.>> "%REPORT%"

REM -------------------- Операционная система --------------------
echo [ Операционная система ]
echo [ Операционная система ]>> "%REPORT%"
echo ----------------------------------------
echo ---------------------------------------->> "%REPORT%"

for /f "tokens=1,* delims==" %%a in ('wmic os get Caption /value ^| find "="') do (
    set "OS_NAME=%%b"
)
for /f "tokens=1,* delims==" %%a in ('wmic os get Version /value ^| find "="') do (
    set "OS_VER=%%b"
)

echo Название: !OS_NAME!
echo Версия:   !OS_VER!
echo.
echo Название: !OS_NAME!>> "%REPORT%"
echo Версия:   !OS_VER!>> "%REPORT%"
echo.>> "%REPORT%"

REM -------------------- Процессор --------------------
echo [ Процессор ]
echo [ Процессор ]>> "%REPORT%"
echo ----------------------------------------
echo ---------------------------------------->> "%REPORT%"

for /f "tokens=1,* delims==" %%a in ('wmic cpu get Name /value ^| find "="') do (
    set "CPU_NAME=%%b"
)

echo Название: !CPU_NAME!
echo.
echo Название: !CPU_NAME!>> "%REPORT%"
echo.>> "%REPORT%"

REM -------------------- Оперативная память --------------------
echo [ Оперативная память ]
echo [ Оперативная память ]>> "%REPORT%"
echo ----------------------------------------
echo ---------------------------------------->> "%REPORT%"

for /f "tokens=1,* delims==" %%a in ('wmic OS get TotalVisibleMemorySize /value ^| find "="') do (
    set "TOTAL_KB=%%b"
)
for /f "tokens=1,* delims==" %%a in ('wmic OS get FreePhysicalMemory /value ^| find "="') do (
    set "FREE_KB=%%b"
)

set /a TOTAL_GB=!TOTAL_KB! / 1048576
set /a FREE_GB=!FREE_KB! / 1048576

echo Всего памяти:    !TOTAL_GB! ГБ
echo Свободно памяти: !FREE_GB! ГБ
echo.
echo Всего памяти:    !TOTAL_GB! ГБ>> "%REPORT%"
echo Свободно памяти: !FREE_GB! ГБ>> "%REPORT%"
echo.>> "%REPORT%"

REM -------------------- Диск C --------------------
echo [ Диск C ]
echo [ Диск C ]>> "%REPORT%"
echo ----------------------------------------
echo ---------------------------------------->> "%REPORT%"

for /f "tokens=1,* delims==" %%a in ('wmic logicaldisk where "DeviceID='C:'" get Size /value ^| find "="') do (
    set "DISK_SIZE=%%b"
)
for /f "tokens=1,* delims==" %%a in ('wmic logicaldisk where "DeviceID='C:'" get FreeSpace /value ^| find "="') do (
    set "DISK_FREE=%%b"
)

set /a DISK_SIZE_GB=!DISK_SIZE! / 1073741824
set /a DISK_FREE_GB=!DISK_FREE! / 1073741824

echo Общий размер:     !DISK_SIZE_GB! ГБ
echo Свободно места:   !DISK_FREE_GB! ГБ
echo.
echo Общий размер:     !DISK_SIZE_GB! ГБ>> "%REPORT%"
echo Свободно места:   !DISK_FREE_GB! ГБ>> "%REPORT%"
echo.>> "%REPORT%"

REM -------------------- Установленные программы --------------------
echo [ Установленные программы ]
echo [ Установленные программы ]>> "%REPORT%"
echo ----------------------------------------
echo ---------------------------------------->> "%REPORT%"
echo Идёт сбор списка программ, подождите...
echo.

REM 64-битные программы
reg query "HKLM\Software\Microsoft\Windows\CurrentVersion\Uninstall" /s /v DisplayName 2>nul | findstr /i "DisplayName" > "%TEMP%\progs1.txt"
REM 32-битные программы на 64-битной системе
reg query "HKLM\Software\WOW6432Node\Microsoft\Windows\CurrentVersion\Uninstall" /s /v DisplayName 2>nul | findstr /i "DisplayName" > "%TEMP%\progs2.txt"

type "%TEMP%\progs1.txt" "%TEMP%\progs2.txt" 2>nul | findstr /i "DisplayName" | sort > "%TEMP%\progs_all.txt"

for /f "tokens=2,*" %%a in ('type "%TEMP%\progs_all.txt"') do (
    set "PROG=%%b"
    if not "!PROG!"=="" (
        echo !PROG!
        echo !PROG!>> "%REPORT%"
    )
)

del "%TEMP%\progs1.txt" "%TEMP%\progs2.txt" "%TEMP%\progs_all.txt" 2>nul

echo.
echo.>> "%REPORT%"
echo ============================================================
echo Отчёт сохранён: %REPORT%
echo ============================================================
echo ============================================================>> "%REPORT%"
echo Отчёт сохранён: %REPORT%>> "%REPORT%"
echo ============================================================>> "%REPORT%"

echo.
pause
