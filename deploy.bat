@echo off
echo ========================================
echo    VF大作战官方网站 - 本地服务器
echo ========================================
echo.
echo 正在启动本地服务器...
echo 服务器地址: http://localhost:8000
echo 按 Ctrl+C 停止服务器
echo.

REM 检查Python是否安装
python --version >nul 2>&1
if %errorlevel% == 0 (
    echo 使用Python启动服务器...
    python -m http.server 8000
) else (
    echo Python未安装，尝试使用Node.js...
    node --version >nul 2>&1
    if %errorlevel% == 0 (
        echo 使用Node.js启动服务器...
        npx serve . -p 8000
    ) else (
        echo 错误：未找到Python或Node.js
        echo 请安装Python或Node.js后重试
        echo.
        echo 或者直接双击index.html文件在浏览器中打开
        pause
    )
)
