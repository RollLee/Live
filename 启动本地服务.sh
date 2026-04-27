#!/bin/bash
# 云闪付AI版生活助手v3 - 本地启动脚本
# 双击运行即可在浏览器中查看

DIR="$(cd "$(dirname "$0")" && pwd)"
PORT=8899

echo "========================================"
echo "  云闪付AI版生活助手v3"
echo "========================================"
echo ""
echo "正在启动本地服务器..."

# 检查 python3 是否可用
if command -v python3 &> /dev/null; then
    echo "使用 python3 启动服务器..."
    echo ""
    echo "请在浏览器中访问: http://localhost:$PORT"
    echo "按 Ctrl+C 停止服务器"
    echo ""
    cd "$DIR/dist" && python3 -m http.server $PORT
# 检查 python 是否可用
elif command -v python &> /dev/null; then
    echo "使用 python 启动服务器..."
    echo ""
    echo "请在浏览器中访问: http://localhost:$PORT"
    echo "按 Ctrl+C 停止服务器"
    echo ""
    cd "$DIR/dist" && python -m http.server $PORT
else
    echo "错误: 未找到 Python，请先安装 Python 3"
    echo "下载地址: https://www.python.org/downloads/"
    echo ""
    read -p "按回车键退出..."
fi
