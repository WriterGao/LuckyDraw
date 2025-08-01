#!/bin/bash

# 抽奖APP启动脚本

echo "🚀 启动抽奖APP..."

# 检查Flutter是否安装
if ! command -v flutter &> /dev/null; then
    echo "❌ Flutter未安装，请先安装Flutter"
    echo "📖 参考：FLUTTER_INSTALL_GUIDE.md"
    exit 1
fi

echo "✅ Flutter已安装: $(flutter --version | head -1)"

# 安装项目依赖
echo "📦 安装项目依赖..."
flutter pub get

# 检查可用设备
echo "📱 检查可用设备..."
flutter devices

# 询问运行方式
echo ""
echo "选择运行方式："
echo "1. Chrome浏览器 (推荐新手)"
echo "2. Android模拟器"
echo "3. iOS模拟器 (仅Mac)"
echo "4. 连接的真实设备"

read -p "请输入数字 (1-4): " choice

case $choice in
    1)
        echo "🌐 在Chrome中启动..."
        flutter run -d chrome
        ;;
    2)
        echo "🤖 在Android模拟器中启动..."
        flutter run -d android
        ;;
    3)
        echo "🍎 在iOS模拟器中启动..."
        flutter run -d ios
        ;;
    4)
        echo "📱 在连接设备中启动..."
        flutter run
        ;;
    *)
        echo "❌ 无效选择，默认使用Chrome"
        flutter run -d chrome
        ;;
esac

echo ""
echo "🎉 抽奖APP已启动！"
echo "🎯 测试功能："
echo "  1. 翻开5张卡片"
echo "  2. 点击设置查看虚假页面"
echo "  3. 星星图标连续点击10次"
echo "  4. 输入密码：123456"
echo "  5. 进入真实设置调整概率"