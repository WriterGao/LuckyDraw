#!/bin/bash

# ⚡ Capacitor APP构建脚本
# 使用Capacitor将HTML应用打包为原生APP

RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
PURPLE='\033[0;35m'
NC='\033[0m'

echo -e "${PURPLE}⚡ Capacitor APP构建向导${NC}"
echo "=================================="
echo ""

# 检查Node.js
if ! command -v node &> /dev/null; then
    echo -e "${RED}❌ 需要安装 Node.js${NC}"
    echo -e "${BLUE}安装方法:${NC}"
    echo "1. 访问: https://nodejs.org"
    echo "2. 下载LTS版本"
    echo "3. 或使用Homebrew: brew install node"
    exit 1
fi

echo -e "${GREEN}✅ Node.js 版本: $(node --version)${NC}"

# 检查应用文件
if [ ! -d "dist" ]; then
    echo -e "${RED}❌ 未找到应用文件，请先运行: ./build_pwa_app.sh${NC}"
    exit 1
fi

echo -e "${GREEN}✅ 应用文件检查通过${NC}"
echo ""

# 创建Capacitor项目
CAPACITOR_DIR="capacitor-app"
echo -e "${BLUE}📂 创建Capacitor项目...${NC}"

if [ -d "$CAPACITOR_DIR" ]; then
    echo -e "${YELLOW}🗑️ 清理旧项目...${NC}"
    rm -rf "$CAPACITOR_DIR"
fi

mkdir -p "$CAPACITOR_DIR"
cd "$CAPACITOR_DIR"

# 初始化npm项目
echo -e "${BLUE}📦 初始化项目...${NC}"
cat > package.json << 'EOF'
{
  "name": "lucky-draw-app",
  "version": "1.0.0",
  "description": "幸运抽奖应用",
  "main": "index.js",
  "scripts": {
    "build": "echo 'Build completed'",
    "android": "npx cap run android",
    "ios": "npx cap run ios"
  },
  "keywords": ["lottery", "lucky", "draw"],
  "author": "LuckyDraw",
  "license": "MIT"
}
EOF

# 安装Capacitor
echo -e "${BLUE}📥 安装Capacitor...${NC}"
npm install @capacitor/core @capacitor/cli @capacitor/android @capacitor/ios --save

if [ $? -ne 0 ]; then
    echo -e "${RED}❌ Capacitor安装失败，检查网络连接${NC}"
    echo -e "${YELLOW}💡 建议使用镜像源:${NC}"
    echo "npm config set registry https://registry.npm.taobao.org"
    exit 1
fi

echo -e "${GREEN}✅ Capacitor安装成功${NC}"

# 初始化Capacitor项目
echo -e "${BLUE}⚡ 初始化Capacitor项目...${NC}"
npx cap init "幸运抽奖" "com.luckydraw.app" --web-dir="../dist"

if [ $? -ne 0 ]; then
    echo -e "${RED}❌ Capacitor初始化失败${NC}"
    exit 1
fi

# 复制应用文件
echo -e "${BLUE}📋 复制应用文件...${NC}"
cp -r ../dist/* ./

# 更新capacitor.config.ts
cat > capacitor.config.ts << 'EOF'
import { CapacitorConfig } from '@capacitor/cli';

const config: CapacitorConfig = {
  appId: 'com.luckydraw.app',
  appName: '幸运抽奖',
  webDir: '.',
  server: {
    androidScheme: 'https'
  },
  plugins: {
    SplashScreen: {
      launchShowDuration: 2000,
      backgroundColor: "#667eea",
      showSpinner: false
    }
  }
};

export default config;
EOF

echo -e "${GREEN}✅ 项目配置完成${NC}"
echo ""

echo -e "${PURPLE}🎯 选择构建平台:${NC}"
echo "1. 📱 Android APK"
echo "2. 🍎 iOS (需要Xcode)"
echo "3. 🔧 只准备项目，手动构建"
echo ""

read -p "请选择 (1-3): " platform_choice

case $platform_choice in
    1)
        echo -e "${YELLOW}📱 构建Android APK...${NC}"
        echo ""
        
        # 检查Android SDK
        if [ -z "$ANDROID_HOME" ] && [ ! -d "$HOME/Library/Android/sdk" ]; then
            echo -e "${RED}❌ 未检测到Android SDK${NC}"
            echo -e "${BLUE}📋 Android SDK安装步骤:${NC}"
            echo "1. 安装Android Studio"
            echo "2. 打开SDK Manager"
            echo "3. 安装Android SDK (API 30+)"
            echo "4. 设置环境变量: export ANDROID_HOME=~/Library/Android/sdk"
            echo ""
            echo -e "${YELLOW}💡 继续操作将尝试添加Android平台...${NC}"
        fi
        
        # 添加Android平台
        echo -e "${BLUE}📱 添加Android平台...${NC}"
        npx cap add android
        
        if [ $? -eq 0 ]; then
            echo -e "${GREEN}✅ Android平台添加成功${NC}"
            echo ""
            echo -e "${BLUE}🔨 构建APK...${NC}"
            
            # 同步文件
            npx cap sync android
            
            # 构建
            cd android
            ./gradlew assembleDebug
            
            if [ $? -eq 0 ]; then
                APK_PATH="app/build/outputs/apk/debug/app-debug.apk"
                if [ -f "$APK_PATH" ]; then
                    cp "$APK_PATH" "../../幸运抽奖.apk"
                    echo -e "${GREEN}🎉 APK构建成功!${NC}"
                    echo -e "${BLUE}📱 APK位置: $(pwd)/../../幸运抽奖.apk${NC}"
                    echo ""
                    echo -e "${PURPLE}📋 安装步骤:${NC}"
                    echo "1. 将APK文件传输到Android手机"
                    echo "2. 手机设置 → 安全 → 允许未知来源"
                    echo "3. 点击APK文件安装"
                else
                    echo -e "${RED}❌ APK文件未找到${NC}"
                fi
            else
                echo -e "${RED}❌ APK构建失败${NC}"
                echo -e "${YELLOW}💡 尝试手动构建:${NC}"
                echo "cd $(pwd) && ./gradlew assembleDebug"
            fi
            cd ..
        else
            echo -e "${RED}❌ Android平台添加失败${NC}"
            echo -e "${YELLOW}💡 请检查Android SDK配置${NC}"
        fi
        ;;
        
    2)
        echo -e "${YELLOW}🍎 构建iOS应用...${NC}"
        echo ""
        
        # 检查Xcode
        if ! command -v xcodebuild &> /dev/null; then
            echo -e "${RED}❌ 未检测到Xcode${NC}"
            echo -e "${BLUE}📋 iOS构建要求:${NC}"
            echo "1. 安装Xcode (Mac App Store)"
            echo "2. 安装Xcode命令行工具: xcode-select --install"
            echo "3. 接受许可协议: sudo xcodebuild -license accept"
            exit 1
        fi
        
        echo -e "${GREEN}✅ Xcode检测通过${NC}"
        
        # 添加iOS平台
        echo -e "${BLUE}🍎 添加iOS平台...${NC}"
        npx cap add ios
        
        if [ $? -eq 0 ]; then
            echo -e "${GREEN}✅ iOS平台添加成功${NC}"
            echo ""
            
            # 同步文件
            npx cap sync ios
            
            echo -e "${BLUE}📱 打开Xcode项目...${NC}"
            npx cap open ios
            
            echo ""
            echo -e "${PURPLE}📋 Xcode构建步骤:${NC}"
            echo "1. 选择开发团队 (Team)"
            echo "2. 选择目标设备或模拟器"
            echo "3. 点击运行按钮 (▶️)"
            echo "4. Archive → Distribute App (发布)"
        else
            echo -e "${RED}❌ iOS平台添加失败${NC}"
        fi
        ;;
        
    3)
        echo -e "${YELLOW}🔧 项目准备完成${NC}"
        echo ""
        echo -e "${PURPLE}📋 手动构建命令:${NC}"
        echo ""
        echo -e "${BLUE}Android:${NC}"
        echo "npx cap add android"
        echo "npx cap sync android"
        echo "cd android && ./gradlew assembleDebug"
        echo ""
        echo -e "${BLUE}iOS:${NC}"
        echo "npx cap add ios"
        echo "npx cap sync ios"
        echo "npx cap open ios"
        echo ""
        ;;
        
    *)
        echo -e "${RED}❌ 无效选择${NC}"
        exit 1
        ;;
esac

cd ..

echo ""
echo -e "${PURPLE}🎉 Capacitor构建完成!${NC}"
echo ""
echo -e "${GREEN}📂 项目位置: $(pwd)/$CAPACITOR_DIR${NC}"
echo ""
echo -e "${BLUE}💡 重要提示:${NC}"
echo "- Capacitor生成的是真正的原生APP"
echo "- 支持所有设备功能"
echo "- 可以发布到应用商店"
echo "- 性能优于WebView应用"