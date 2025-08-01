#!/bin/bash

# 🚀 幸运抽奖APP - 三平台自动打包脚本
# 支持: iOS, Android, 鸿蒙

set -e  # 遇到错误立即退出

# 颜色输出
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
PURPLE='\033[0;35m'
NC='\033[0m' # No Color

# 项目信息
APP_NAME="幸运抽奖"
VERSION="1.0.0"
BUILD_NUMBER="1"

echo -e "${PURPLE}🎲 ${APP_NAME} - 三平台打包脚本${NC}"
echo -e "${BLUE}版本: ${VERSION} (${BUILD_NUMBER})${NC}"
echo "=================================="

# 检查Flutter环境
echo -e "${YELLOW}🔍 检查Flutter环境...${NC}"
if ! command -v flutter &> /dev/null; then
    echo -e "${RED}❌ Flutter未安装或不在PATH中${NC}"
    echo "请先安装Flutter: https://docs.flutter.dev/get-started/install"
    exit 1
fi

# 显示Flutter版本
flutter --version

# 检查Flutter doctor
echo -e "${YELLOW}🏥 运行Flutter doctor...${NC}"
flutter doctor

# 进入项目目录
PROJECT_DIR="/Users/gao/Documents/小目标/LuckyDraw"
if [ ! -d "$PROJECT_DIR" ]; then
    echo -e "${RED}❌ 项目目录不存在: $PROJECT_DIR${NC}"
    exit 1
fi

cd "$PROJECT_DIR"
echo -e "${GREEN}📁 项目目录: $(pwd)${NC}"

# 清理项目
echo -e "${YELLOW}🧹 清理项目...${NC}"
flutter clean
flutter pub get

# 创建输出目录
OUTPUT_DIR="$PROJECT_DIR/builds"
mkdir -p "$OUTPUT_DIR/android"
mkdir -p "$OUTPUT_DIR/ios"
mkdir -p "$OUTPUT_DIR/harmony"

echo -e "${GREEN}📦 输出目录: $OUTPUT_DIR${NC}"

# ===============================
# Android 打包
# ===============================
echo -e "${BLUE}🤖 开始Android打包...${NC}"

echo "📱 构建Android APK..."
flutter build apk --release --split-per-abi

echo "📦 构建Android App Bundle..."
flutter build appbundle --release

# 复制Android文件到输出目录
if [ -f "build/app/outputs/flutter-apk/app-release.apk" ]; then
    cp build/app/outputs/flutter-apk/app-release.apk "$OUTPUT_DIR/android/${APP_NAME}-v${VERSION}-universal.apk"
    echo -e "${GREEN}✅ Android通用APK: ${OUTPUT_DIR}/android/${APP_NAME}-v${VERSION}-universal.apk${NC}"
fi

if [ -f "build/app/outputs/flutter-apk/app-arm64-v8a-release.apk" ]; then
    cp build/app/outputs/flutter-apk/app-arm64-v8a-release.apk "$OUTPUT_DIR/android/${APP_NAME}-v${VERSION}-arm64.apk"
    echo -e "${GREEN}✅ Android ARM64 APK: ${OUTPUT_DIR}/android/${APP_NAME}-v${VERSION}-arm64.apk${NC}"
fi

if [ -f "build/app/outputs/bundle/release/app-release.aab" ]; then
    cp build/app/outputs/bundle/release/app-release.aab "$OUTPUT_DIR/android/${APP_NAME}-v${VERSION}.aab"
    echo -e "${GREEN}✅ Android App Bundle: ${OUTPUT_DIR}/android/${APP_NAME}-v${VERSION}.aab${NC}"
fi

# ===============================
# iOS 打包
# ===============================
echo -e "${BLUE}🍎 开始iOS打包...${NC}"

if [[ "$OSTYPE" == "darwin"* ]]; then
    echo "📱 构建iOS应用..."
    flutter build ios --release --no-codesign
    
    if [ -d "build/ios/Release-iphoneos/Runner.app" ]; then
        cp -r build/ios/Release-iphoneos/Runner.app "$OUTPUT_DIR/ios/${APP_NAME}.app"
        echo -e "${GREEN}✅ iOS App: ${OUTPUT_DIR}/ios/${APP_NAME}.app${NC}"
        echo -e "${YELLOW}⚠️  iOS需要在Xcode中手动签名和导出IPA${NC}"
        echo -e "${YELLOW}💡 打开: open ios/Runner.xcworkspace${NC}"
    fi
else
    echo -e "${YELLOW}⚠️  iOS打包需要在macOS上进行${NC}"
fi

# ===============================
# 鸿蒙打包准备
# ===============================
echo -e "${BLUE}🦋 鸿蒙打包准备...${NC}"

# 检查是否有DevEco Studio
if [ -d "/Applications/DevEco Studio.app" ]; then
    echo -e "${GREEN}✅ 检测到DevEco Studio${NC}"
    echo -e "${YELLOW}💡 鸿蒙打包需要在DevEco Studio中完成:${NC}"
    echo "   1. 打开DevEco Studio"
    echo "   2. 导入Flutter项目"
    echo "   3. 配置鸿蒙目标平台"
    echo "   4. 构建HAP文件"
else
    echo -e "${YELLOW}⚠️  请安装DevEco Studio进行鸿蒙打包${NC}"
    echo "   下载地址: https://developer.harmonyos.com/cn/develop/deveco-studio"
fi

# ===============================
# 创建打包信息文件
# ===============================
cat > "$OUTPUT_DIR/build_info.txt" << EOF
${APP_NAME} 打包信息
==================

版本: ${VERSION}
构建号: ${BUILD_NUMBER}
打包时间: $(date)
Flutter版本: $(flutter --version | head -1)

输出文件:
├── android/
│   ├── ${APP_NAME}-v${VERSION}-universal.apk
│   ├── ${APP_NAME}-v${VERSION}-arm64.apk
│   └── ${APP_NAME}-v${VERSION}.aab
├── ios/
│   └── ${APP_NAME}.app (需要手动签名)
└── harmony/
    └── (需要DevEco Studio打包)

安装说明:
- Android: 直接安装APK文件
- iOS: 需要通过Xcode签名后安装
- 鸿蒙: 通过DevEco Studio生成HAP文件

功能特性:
✅ 5张扑克牌翻牌抽奖
✅ 概率控制系统 (星星图标点击10次 → 密码123456)
✅ 虚假设置页面对外展示
✅ 真实设置页面精确控制概率
✅ 本地数据持久化存储
✅ 美观的UI界面和动画效果

EOF

# ===============================
# 打包完成总结
# ===============================
echo "=================================="
echo -e "${PURPLE}🎉 打包完成！${NC}"
echo -e "${GREEN}📁 输出目录: $OUTPUT_DIR${NC}"
echo ""
echo -e "${BLUE}📊 文件大小统计:${NC}"
if [ -f "$OUTPUT_DIR/android/${APP_NAME}-v${VERSION}-universal.apk" ]; then
    SIZE=$(du -h "$OUTPUT_DIR/android/${APP_NAME}-v${VERSION}-universal.apk" | cut -f1)
    echo -e "   🤖 Android APK: ${SIZE}"
fi

if [ -d "$OUTPUT_DIR/ios/${APP_NAME}.app" ]; then
    SIZE=$(du -sh "$OUTPUT_DIR/ios/${APP_NAME}.app" | cut -f1)
    echo -e "   🍎 iOS App: ${SIZE}"
fi

echo ""
echo -e "${YELLOW}📋 下一步操作:${NC}"
echo "1. Android: 可直接安装APK文件测试"
echo "2. iOS: 打开 ios/Runner.xcworkspace 在Xcode中签名"
echo "3. 鸿蒙: 使用DevEco Studio导入项目并打包"
echo ""
echo -e "${GREEN}✨ 幸运抽奖APP三平台打包完成！${NC}"

# 自动打开输出目录
if [[ "$OSTYPE" == "darwin"* ]]; then
    open "$OUTPUT_DIR"
fi