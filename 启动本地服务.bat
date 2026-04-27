@echo off
chcp 65001 >nul
title 云闪付AI版生活助手v3

echo ========================================
echo   云闪付AI版生活助手v3
echo ========================================
echo.
echo 正在启动本地服务器...
echo.

cd /d "%~dp0dist"

:: 尝试使用 python3
where python3 >nul 2>&1
if %errorlevel%==0 (
    echo 请在浏览器中访问: http://localhost:8899
    echo 按 Ctrl+C 停止服务器
    echo.
    python3 -m http.server 8899
    goto :end
)

:: 尝试使用 python
where python >nul 2>&1
if %errorlevel%==0 (
    echo 请在浏览器中访问: http://localhost:8899
    echo 按 Ctrl+C 停止服务器
    echo.
    python -m http.server 8899
    goto :end
)

echo 错误: 未找到 Python，请先安装 Python 3
echo 下载地址: https://www.python.org/downloads/
echo.
pause

:end
