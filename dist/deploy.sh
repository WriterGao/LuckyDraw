#!/bin/bash

# 简单HTTP服务器，用于本地测试
echo "🚀 启动本地服务器..."
echo "📱 访问地址: http://localhost:8080"
echo "💡 手机访问: http://你的IP:8080"
echo ""

# 尝试不同的方法启动服务器
if command -v python3 &> /dev/null; then
    echo "使用Python3启动..."
    python3 -m http.server 8080
elif command -v python &> /dev/null; then
    echo "使用Python启动..."
    python -m SimpleHTTPServer 8080  
elif command -v node &> /dev/null && command -v npx &> /dev/null; then
    echo "使用Node.js启动..."
    npx http-server . -p 8080
else
    echo "❌ 未找到Python或Node.js"
    echo "请安装其中之一来启动服务器"
fi
