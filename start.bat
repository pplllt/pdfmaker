@echo off
chcp 65001 >nul
title PDFMaker 启动脚本

echo ========================================
echo    PDFMaker - 公司文档生成系统
echo ========================================
echo.

REM 检查 Python
where py >nul 2>nul
if %errorlevel% neq 0 (
    echo [错误] 未找到 Python，请先安装 Python 3.11
    pause
    exit /b 1
)
echo [✓] Python 已安装

REM 检查 Node.js
where node >nul 2>nul
if %errorlevel% neq 0 (
    echo [错误] 未找到 Node.js，请先安装 Node.js
    pause
    exit /b 1
)
echo [✓] Node.js 已安装

echo.
echo 正在启动后端服务...
cd /d "%~dp0backend"
start "PDFMaker Backend" py -3.11 manage.py runserver
timeout /t 3 /nobreak >nul

echo 正在启动前端服务...
cd /d "%~dp0frontend"
start "PDFMaker Frontend" "C:\Program Files\nodejs\npm.cmd" run dev

echo.
echo ========================================
echo    服务启动成功！
echo ========================================
echo.
echo 前端地址：http://localhost:5173
echo 后端地址：http://localhost:8000
echo.
echo 测试账号：
echo   用户名：testuser
echo   密码：123456
echo.
echo 按任意键退出此窗口...
pause >nul
