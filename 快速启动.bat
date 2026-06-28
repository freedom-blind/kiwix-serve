@echo off
chcp 65001 >nul
setlocal enabledelayedexpansion

set "BASE_DIR=%~dp0"
set "PORT=9090"
set "INDEX=0"

:menu
cls
set "INDEX=0"

title kiwix本地服务快速启动

echo ============================
echo kiwix本地服务快速启动
echo - Ludwig von bach
echo ============================
echo.

REM ====== 扫描 ZIM 文件 ======
for /r "%BASE_DIR%" %%f in (*.zim) do (
set /a INDEX+=1
set "file[!INDEX!]=%%f"
echo !INDEX!. %%~nxf
)

echo.
echo 0. 自定义端口
echo.

set /p choice=请输入编号:

set "choice=%choice: =%"

REM ====== 自定义端口 ======
if "%choice%"=="0" (
set /p PORT=请输入端口:
goto menu
)

call set "ZIM_FILE=%%file[%choice%]%%"

if not defined ZIM_FILE (
echo 无效选择
pause
goto menu
)

echo.
echo ============================
echo 正在启动:
echo %ZIM_FILE%
echo 端口: %PORT%
echo ============================
echo.

REM ====== 关闭旧服务 ======
taskkill /F /IM kiwix-serve.exe >nul 2>&1
timeout /t 1 >nul

REM ====== 启动 Kiwix ======
start "" kiwix-serve.exe -p %PORT% "%ZIM_FILE%"

timeout /t 2 >nul

REM ====== 打开浏览器 ======
start "" http://127.0.0.1:%PORT%

pause
goto menu

endlocal