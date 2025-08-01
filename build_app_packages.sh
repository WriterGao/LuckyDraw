#!/bin/bash

# 📱 幸运抽奖 - APP打包主菜单
# 多种方案构建真正的手机APP

RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
PURPLE='\033[0;35m'
CYAN='\033[0;36m'
NC='\033[0m'

clear
echo -e "${PURPLE}"
echo "███████████████████████████████████████████████"
echo "█                                             █"
echo "█       🎲 幸运抽奖 - APP打包中心 📱          █"
echo "█                                             █"
echo "███████████████████████████████████████████████"
echo -e "${NC}"
echo ""

# 检查应用文件
if [ ! -d "dist" ]; then
    echo -e "${RED}❌ 应用文件未找到${NC}"
    echo -e "${BLUE}请先运行: ./build_pwa_app.sh${NC}"
    exit 1
fi

echo -e "${GREEN}✅ 应用文件检查通过${NC}"
echo ""

echo -e "${CYAN}🎯 选择APP打包方案：${NC}"
echo ""
echo -e "${BLUE}┌─────────────────────────────────────────────────┐${NC}"
echo -e "${BLUE}│  快速方案 (5-10分钟)                            │${NC}"
echo -e "${BLUE}└─────────────────────────────────────────────────┘${NC}"
echo -e "${GREEN}1. 📱 PWA安装到手机${NC} (推荐⭐⭐⭐)"
echo "   ✅ 等同原生APP体验"
echo "   ✅ 支持离线使用"
echo "   ✅ 桌面图标启动"
echo "   ✅ 5分钟完成"
echo ""
echo -e "${GREEN}2. 🌐 在线APK生成${NC} (简单⭐⭐⭐)"
echo "   ✅ 真正的APK安装包"
echo "   ✅ 免费在线构建"
echo "   ✅ 无需技术知识"
echo "   ✅ 10分钟完成"
echo ""

echo -e "${BLUE}┌─────────────────────────────────────────────────┐${NC}"
echo -e "${BLUE}│  专业方案 (30-60分钟)                           │${NC}"
echo -e "${BLUE}└─────────────────────────────────────────────────┘${NC}"
echo -e "${YELLOW}3. ⚡ Capacitor构建${NC} (现代⭐⭐)"
echo "   ✅ 现代混合应用框架"
echo "   ✅ 原生性能"
echo "   ✅ 支持所有平台"
echo "   ✅ 可发布应用商店"
echo ""
echo -e "${YELLOW}4. 🛠️ 修复Flutter环境${NC} (传统⭐)"
echo "   ✅ 官方原生应用"
echo "   ✅ 最佳性能"
echo "   ✅ 支持所有平台"
echo "   ✅ 需要解决网络问题"
echo ""

echo -e "${BLUE}┌─────────────────────────────────────────────────┐${NC}"
echo -e "${BLUE}│  信息查看                                       │${NC}"
echo -e "${BLUE}└─────────────────────────────────────────────────┘${NC}"
echo -e "${CYAN}5. 📖 查看详细对比${NC}"
echo -e "${CYAN}6. 🔍 检查系统环境${NC}"
echo -e "${CYAN}7. ❌ 退出${NC}"
echo ""

read -p "请选择方案 (1-7): " choice

case $choice in
    1)
        echo -e "${GREEN}🚀 启动PWA手机安装向导...${NC}"
        echo ""
        ./install_to_phone.sh
        ;;
        
    2)
        echo -e "${GREEN}🚀 启动在线APK生成向导...${NC}"
        echo ""
        ./install_to_phone.sh
        echo ""
        echo -e "${YELLOW}💡 在弹出的选项中选择 '3. 📦 生成APK安装包'${NC}"
        ;;
        
    3)
        echo -e "${GREEN}🚀 启动Capacitor构建...${NC}"
        echo ""
        ./build_capacitor_app.sh
        ;;
        
    4)
        echo -e "${GREEN}🚀 启动Flutter环境修复...${NC}"
        echo ""
        ./fix_flutter_env.sh
        
        if [ $? -eq 0 ]; then
            echo ""
            echo -e "${BLUE}🎯 Flutter修复完成，开始构建APP...${NC}"
            
            read -p "选择构建平台 (1=Android, 2=iOS, 3=全部): " flutter_platform
            
            case $flutter_platform in
                1)
                    echo -e "${YELLOW}📱 构建Android APK...${NC}"
                    flutter build apk --release
                    
                    if [ $? -eq 0 ]; then
                        APK_PATH="build/app/outputs/flutter-apk/app-release.apk"
                        if [ -f "$APK_PATH" ]; then
                            cp "$APK_PATH" "幸运抽奖_Flutter.apk"
                            echo -e "${GREEN}🎉 APK构建成功: 幸运抽奖_Flutter.apk${NC}"
                        fi
                    fi
                    ;;
                2)
                    echo -e "${YELLOW}🍎 构建iOS应用...${NC}"
                    flutter build ios --release
                    
                    if [ $? -eq 0 ]; then
                        echo -e "${GREEN}✅ iOS构建完成${NC}"
                        echo -e "${BLUE}📱 用Xcode打开项目进行签名和分发${NC}"
                        open ios/Runner.xcworkspace
                    fi
                    ;;
                3)
                    echo -e "${YELLOW}🌍 构建所有平台...${NC}"
                    flutter build apk --release
                    flutter build ios --release
                    ;;
            esac
        fi
        ;;
        
    5)
        echo -e "${BLUE}📊 各方案详细对比：${NC}"
        echo ""
        echo -e "${GREEN}┌─────────────────┬─────────┬─────────┬───────────┬─────────────┐${NC}"
        echo -e "${GREEN}│ 方案            │ 时间    │ 难度    │ APP质量   │ 适用场景    │${NC}"
        echo -e "${GREEN}├─────────────────┼─────────┼─────────┼───────────┼─────────────┤${NC}"
        echo -e "${GREEN}│ PWA手机安装     │ 5分钟   │ 极简    │ 原生级    │ 快速体验    │${NC}"
        echo -e "${GREEN}│ 在线APK生成     │ 10分钟  │ 简单    │ 原生      │ 真实APK     │${NC}"
        echo -e "${GREEN}│ Capacitor构建   │ 30分钟  │ 中等    │ 高        │ 专业开发    │${NC}"
        echo -e "${GREEN}│ Flutter原生     │ 60分钟  │ 困难    │ 最高      │ 企业级      │${NC}"
        echo -e "${GREEN}└─────────────────┴─────────┴─────────┴───────────┴─────────────┘${NC}"
        echo ""
        echo -e "${PURPLE}💡 推荐选择：${NC}"
        echo -e "${BLUE}• 快速测试：选择方案1 (PWA)${NC}"
        echo -e "${BLUE}• 分享给朋友：选择方案2 (在线APK)${NC}"
        echo -e "${BLUE}• 专业开发：选择方案3 (Capacitor)${NC}"
        echo ""
        read -p "按回车键返回主菜单..." 
        ./build_app_packages.sh
        ;;
        
    6)
        echo -e "${BLUE}🔍 检查系统环境：${NC}"
        echo ""
        
        echo -e "${YELLOW}📱 Node.js环境：${NC}"
        if command -v node &> /dev/null; then
            echo -e "  ✅ Node.js: $(node --version)"
            echo -e "  ✅ npm: $(npm --version)"
        else
            echo -e "  ❌ Node.js未安装"
            echo -e "  💡 安装: brew install node"
        fi
        echo ""
        
        echo -e "${YELLOW}🛠️ Flutter环境：${NC}"
        if command -v flutter &> /dev/null; then
            echo -e "  ✅ Flutter已安装"
            flutter --version 2>/dev/null | head -1
        else
            echo -e "  ❌ Flutter未安装或配置错误"
        fi
        echo ""
        
        echo -e "${YELLOW}📱 Android环境：${NC}"
        if [ -d "$HOME/Library/Android/sdk" ]; then
            echo -e "  ✅ Android SDK已安装"
        else
            echo -e "  ❌ Android SDK未安装"
            echo -e "  💡 安装Android Studio"
        fi
        echo ""
        
        echo -e "${YELLOW}🍎 iOS环境：${NC}"
        if command -v xcodebuild &> /dev/null; then
            echo -e "  ✅ Xcode已安装"
            echo -e "  ✅ 版本: $(xcodebuild -version | head -1)"
        else
            echo -e "  ❌ Xcode未安装"
            echo -e "  💡 安装: Mac App Store"
        fi
        echo ""
        
        echo -e "${YELLOW}🌐 网络环境：${NC}"
        echo -n "  测试Google连接: "
        curl -s --connect-timeout 3 https://www.google.com > /dev/null
        if [ $? -eq 0 ]; then
            echo -e "✅"
        else
            echo -e "❌ (影响Flutter下载)"
        fi
        
        echo -n "  测试GitHub连接: "
        curl -s --connect-timeout 3 https://github.com > /dev/null
        if [ $? -eq 0 ]; then
            echo -e "✅"
        else
            echo -e "❌"
        fi
        
        echo -n "  测试npm镜像: "
        curl -s --connect-timeout 3 https://registry.npmjs.org > /dev/null
        if [ $? -eq 0 ]; then
            echo -e "✅"
        else
            echo -e "❌"
        fi
        echo ""
        
        read -p "按回车键返回主菜单..."
        ./build_app_packages.sh
        ;;
        
    7)
        echo -e "${GREEN}👋 感谢使用幸运抽奖APP构建工具！${NC}"
        echo ""
        echo -e "${BLUE}💡 小贴士：${NC}"
        echo "- PWA安装体验最接近原生APP"
        echo "- 在线APK生成最适合分享"
        echo "- 所有数据都保存在本地"
        echo "- 支持完全离线使用"
        echo ""
        exit 0
        ;;
        
    *)
        echo -e "${RED}❌ 无效选择，请重新运行脚本${NC}"
        exit 1
        ;;
esac

echo ""
echo -e "${PURPLE}🎉 操作完成！${NC}"
echo ""
echo -e "${BLUE}💡 如需其他操作，请重新运行: ./build_app_packages.sh${NC}"