@echo off
chcp 65001 >nul
title 图片AI搜索
cd /d "%~dp0"
echo ====================================
echo    本地图片语义搜索工具
echo ====================================
echo.
echo 选择操作：
echo   1. 建库（首次运行）
echo   2. 增量更新
echo   3. 搜索图片
echo   4. 退出
echo.
set /p choice=请输入选项(1-4): 

if "%choice%"=="1" goto scan
if "%choice%"=="2" goto update
if "%choice%"=="3" goto search
if "%choice%"=="4" goto end

:scan
echo.
echo 开始全量建库（约需2小时）...
python scripts\scan.py
pause
goto end

:update
echo.
echo 开始增量更新...
python scripts\update.py
pause
goto end

:search
echo.
set /p keyword:=请输入搜索关键词: 
if not defined keyword (
    echo 未输入关键词！
    pause
    goto end
)
python scripts\search.py "%keyword%"
pause
goto end

:end