#!/bin/bash

# 🚀 基于Cordova的快速打包方案
# 将HTML应用打包成iOS/Android原生应用

set -e

RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
PURPLE='\033[0;35m'
NC='\033[0m'

echo -e "${PURPLE}🎲 幸运抽奖 - Cordova快速打包${NC}"
echo "=================================="

# 检查Node.js
if ! command -v node &> /dev/null; then
    echo -e "${RED}❌ 需要安装Node.js${NC}"
    echo "请访问: https://nodejs.org/ 下载安装"
    exit 1
fi

# 检查npm
if ! command -v npm &> /dev/null; then
    echo -e "${RED}❌ 需要安装npm${NC}"
    exit 1
fi

echo -e "${GREEN}✅ Node.js版本: $(node --version)${NC}"
echo -e "${GREEN}✅ npm版本: $(npm --version)${NC}"

# 安装Cordova
echo -e "${YELLOW}📦 安装Cordova...${NC}"
if ! command -v cordova &> /dev/null; then
    npm install -g cordova
fi

echo -e "${GREEN}✅ Cordova版本: $(cordova --version)${NC}"

# 创建www目录并复制文件
echo -e "${YELLOW}📁 准备项目文件...${NC}"
mkdir -p www

# 复制HTML文件到www目录
cp test_flutter.html www/index.html

# 创建简单的图标 (可以后续替换为真实图标)
echo -e "${YELLOW}🎨 创建应用图标...${NC}"
cat > www/icon.svg << 'EOF'
<svg width="512" height="512" xmlns="http://www.w3.org/2000/svg">
  <defs>
    <linearGradient id="gradient" x1="0%" y1="0%" x2="100%" y2="100%">
      <stop offset="0%" style="stop-color:#667eea;stop-opacity:1" />
      <stop offset="100%" style="stop-color:#764ba2;stop-opacity:1" />
    </linearGradient>
  </defs>
  <rect width="512" height="512" fill="url(#gradient)" rx="100"/>
  <text x="256" y="320" font-family="Arial" font-size="200" fill="white" text-anchor="middle">🎲</text>
</svg>
EOF

# 如果有ImageMagick，转换为PNG，否则使用在线工具提示
if command -v convert &> /dev/null; then
    convert www/icon.svg www/icon.png
    echo -e "${GREEN}✅ 图标已生成${NC}"
else
    echo -e "${YELLOW}⚠️  请手动将icon.svg转换为icon.png，或安装ImageMagick${NC}"
    # 创建一个简单的PNG图标作为占位符
    echo "iVBORw0KGgoAAAANSUhEUgAAAAEAAAABCAYAAAAfFcSJAAAADUlEQVR42mNkYPhfDwAChwGA60e6kgAAAABJRU5ErkJggg==" | base64 -d > www/icon.png
fi

# 创建启动画面
cp www/icon.png www/splash.png 2>/dev/null || echo "使用图标作为启动画面"

# 初始化Cordova项目 (如果还没有)
if [ ! -d "platforms" ]; then
    echo -e "${YELLOW}🔧 初始化Cordova项目...${NC}"
    cordova create . com.luckydraw.app "幸运抽奖" --copy-from=www
    
    # 复制我们的配置文件
    cp config.xml ./
fi

# 添加平台
echo -e "${YELLOW}📱 添加目标平台...${NC}"

# Android平台
if [[ "$OSTYPE" == "linux-gnu"* ]] || [[ "$OSTYPE" == "darwin"* ]]; then
    if ! cordova platform list | grep -q android; then
        cordova platform add android
        echo -e "${GREEN}✅ Android平台已添加${NC}"
    fi
fi

# iOS平台 (仅macOS)
if [[ "$OSTYPE" == "darwin"* ]]; then
    if ! cordova platform list | grep -q ios; then
        cordova platform add ios
        echo -e "${GREEN}✅ iOS平台已添加${NC}"
    fi
fi

# 构建应用
echo -e "${BLUE}🔨 开始构建应用...${NC}"

# 准备构建
cordova prepare

# Android构建
if cordova platform list | grep -q android; then
    echo -e "${YELLOW}🤖 构建Android应用...${NC}"
    cordova build android --release
    
    if [ -f "platforms/android/app/build/outputs/apk/release/app-release-unsigned.apk" ]; then
        cp platforms/android/app/build/outputs/apk/release/app-release-unsigned.apk "./幸运抽奖-v1.0.0-android.apk"
        echo -e "${GREEN}✅ Android APK: ./幸运抽奖-v1.0.0-android.apk${NC}"
    fi
fi

# iOS构建 (macOS only)
if [[ "$OSTYPE" == "darwin"* ]] && cordova platform list | grep -q ios; then
    echo -e "${YELLOW}🍎 构建iOS应用...${NC}"
    cordova build ios --release
    echo -e "${GREEN}✅ iOS项目已构建，请在Xcode中打开进行签名${NC}"
    echo -e "${BLUE}💡 Xcode项目位置: platforms/ios/幸运抽奖.xcodeproj${NC}"
fi

# 创建安装说明
cat > INSTALL_GUIDE.txt << EOF
🎲 幸运抽奖APP - 安装指南
=======================

📱 Android安装:
1. 在手机上启用"未知来源安装"
2. 传输APK文件到手机: 幸运抽奖-v1.0.0-android.apk
3. 点击APK文件安装

🍎 iOS安装:
1. 打开Xcode项目: platforms/ios/幸运抽奖.xcodeproj
2. 选择开发者证书签名
3. 连接iPhone后点击运行安装

✨ 应用功能:
- 5张扑克牌翻牌抽奖
- 星星图标连续点击10次进入管理员模式
- 密码: 123456
- 可精确控制每个位置每个数字的出现概率
- 设置自动保存到本地

📊 技术信息:
- 基于Cordova/PhoneGap技术
- HTML5 + JavaScript实现
- 支持离线使用
- 本地数据存储

🔧 如果遇到问题:
1. 确保手机已启用开发者模式
2. Android需要允许未知来源安装
3. iOS需要信任开发者证书

享受抽奖乐趣! 🎉
EOF

echo "=================================="
echo -e "${PURPLE}🎉 打包完成！${NC}"
echo -e "${GREEN}📁 输出文件:${NC}"
echo "   🤖 Android: 幸运抽奖-v1.0.0-android.apk"
echo "   🍎 iOS: platforms/ios/幸运抽奖.xcodeproj"
echo "   📖 安装说明: INSTALL_GUIDE.txt"
echo ""
echo -e "${YELLOW}💡 下一步:${NC}"
echo "1. Android用户可直接安装APK"
echo "2. iOS用户需要用Xcode签名后安装"
echo "3. 阅读INSTALL_GUIDE.txt了解详细步骤"
echo ""
echo -e "${GREEN}✨ 基于Web技术的原生应用打包完成！${NC}"

# 自动打开目录 (macOS)
if [[ "$OSTYPE" == "darwin"* ]]; then
    open .
fi