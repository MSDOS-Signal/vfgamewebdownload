#!/bin/bash

echo "========================================"
echo "   VF大作战官方网站 - 本地服务器"
echo "========================================"
echo ""
echo "正在启动本地服务器..."
echo "服务器地址: http://localhost:8000"
echo "按 Ctrl+C 停止服务器"
echo ""

# 检查Python是否安装
if command -v python3 &> /dev/null; then
    echo "使用Python3启动服务器..."
    python3 -m http.server 8000
elif command -v python &> /dev/null; then
    echo "使用Python启动服务器..."
    python -m http.server 8000
elif command -v node &> /dev/null; then
    echo "使用Node.js启动服务器..."
    npx serve . -p 8000
elif command -v php &> /dev/null; then
    echo "使用PHP启动服务器..."
    php -S localhost:8000
else
    echo "错误：未找到Python、Node.js或PHP"
    echo "请安装以下任一工具后重试："
    echo "  - Python3: sudo apt install python3 (Ubuntu/Debian)"
    echo "  - Node.js: curl -fsSL https://deb.nodesource.com/setup_lts.x | sudo -E bash -"
    echo "  - PHP: sudo apt install php (Ubuntu/Debian)"
    echo ""
    echo "或者直接双击index.html文件在浏览器中打开"
    read -p "按回车键退出..."
fi
