#!/bin/bash

# 📱 幸运抽奖 - 手机APP安装向导
# 将PWA安装到手机，体验等同原生APP

RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
PURPLE='\033[0;35m'
NC='\033[0m'

echo -e "${PURPLE}📱 手机APP安装向导${NC}"
echo "=============================="
echo ""

# 检查dist目录
if [ ! -d "dist" ]; then
    echo -e "${RED}❌ 未找到应用文件，请先运行：./build_pwa_app.sh${NC}"
    exit 1
fi

# 获取本机IP地址
echo -e "${BLUE}🔍 检测网络配置...${NC}"
if [[ "$OSTYPE" == "darwin"* ]]; then
    # macOS
    LOCAL_IP=$(ifconfig | grep "inet " | grep -v 127.0.0.1 | awk '{print $2}' | head -1)
    WIFI_NAME=$(networksetup -getairportnetwork en0 | cut -d':' -f2 | sed 's/^ *//')
else
    # Linux
    LOCAL_IP=$(hostname -I | awk '{print $1}')
    WIFI_NAME="当前WiFi网络"
fi

if [ -z "$LOCAL_IP" ]; then
    echo -e "${RED}❌ 未检测到网络连接，请检查WiFi设置${NC}"
    exit 1
fi

echo -e "${GREEN}✅ 网络配置：${NC}"
echo -e "   📶 WiFi: ${WIFI_NAME}"
echo -e "   🖥️  电脑IP: ${LOCAL_IP}"
echo ""

echo -e "${PURPLE}🎯 选择安装方式：${NC}"
echo "1. 💻 局域网安装 (手机连同一WiFi)"
echo "2. 🌐 在线安装 (上传到免费服务)"  
echo "3. 📦 生成APK安装包"
echo "4. ❓ 查看详细说明"
echo ""

read -p "请选择 (1-4): " choice

case $choice in
    1)
        echo -e "${YELLOW}💻 启动局域网安装服务...${NC}"
        echo ""
        echo -e "${GREEN}📋 手机安装步骤：${NC}"
        echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
        echo -e "${BLUE}第1步：确保手机连接WiFi${NC}"
        echo -e "   📶 WiFi名称: ${WIFI_NAME}"
        echo ""
        echo -e "${BLUE}第2步：手机浏览器访问${NC}"
        echo -e "   🔗 地址: ${GREEN}http://${LOCAL_IP}:8080${NC}"
        echo "   💡 建议复制地址发送到手机"
        echo ""
        echo -e "${BLUE}第3步：安装到桌面${NC}"
        echo "   📱 Android: 点击地址栏'安装'或'添加到主屏幕'"
        echo "   🍎 iPhone: 点击分享按钮 → '添加到主屏幕'"
        echo ""
        echo -e "${BLUE}第4步：享受APP${NC}"
        echo "   ✨ 桌面图标启动，全屏运行"
        echo "   🔄 支持离线使用"
        echo "   ⚙️ 所有功能完整保留"
        echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
        echo ""
        echo -e "${YELLOW}🚀 正在启动服务器...${NC}"
        echo -e "${RED}按 Ctrl+C 停止服务器${NC}"
        echo ""
        
        # 启动服务器
        cd dist
        echo -e "${GREEN}✅ 服务器已启动！${NC}"
        echo -e "${PURPLE}📱 手机访问: http://${LOCAL_IP}:8080${NC}"
        echo ""
        
        # 尝试自动打开二维码生成（如果有在线工具）
        QR_URL="https://api.qrserver.com/v1/create-qr-code/?size=200x200&data=http://${LOCAL_IP}:8080"
        echo -e "${BLUE}💡 扫描二维码快速访问：${NC}"
        echo -e "${BLUE}   ${QR_URL}${NC}"
        echo ""
        
        python3 -m http.server 8080
        ;;
        
    2)
        echo -e "${YELLOW}🌐 在线安装准备中...${NC}"
        echo ""
        echo -e "${GREEN}📋 推荐方案：${NC}"
        echo ""
        echo -e "${BLUE}方案A: Netlify (最简单)${NC}"
        echo "1. 访问: https://netlify.com"
        echo "2. 注册免费账号"
        echo "3. 拖拽上传 dist 文件夹"
        echo "4. 获得永久链接"
        echo "5. 手机访问链接安装APP"
        echo ""
        
        echo -e "${BLUE}方案B: GitHub Pages${NC}"
        echo "1. 访问: https://github.com"
        echo "2. 创建新仓库"
        echo "3. 上传 dist 目录文件"
        echo "4. 启用 Pages 功能"
        echo "5. 访问: https://用户名.github.io/仓库名"
        echo ""
        
        # 创建上传包
        echo -e "${YELLOW}📦 准备上传文件...${NC}"
        cd dist
        zip -r "../幸运抽奖_在线版.zip" .
        cd ..
        
        echo -e "${GREEN}✅ 已创建上传包: 幸运抽奖_在线版.zip${NC}"
        echo ""
        echo -e "${PURPLE}🎯 下一步操作：${NC}"
        echo "1. 选择上述任一方案"
        echo "2. 上传 '幸运抽奖_在线版.zip'"
        echo "3. 获得在线链接"
        echo "4. 手机访问安装APP"
        echo ""
        
        read -p "是否自动打开Netlify网站？(y/n): " -r
        if [[ $REPLY =~ ^[Yy]$ ]] && [[ "$OSTYPE" == "darwin"* ]]; then
            open "https://netlify.com"
        fi
        ;;
        
    3)
        echo -e "${YELLOW}📦 APK安装包生成向导${NC}"
        echo ""
        echo -e "${GREEN}📋 在线APK生成服务：${NC}"
        echo ""
        echo -e "${BLUE}推荐服务A: PWABuilder (微软官方)${NC}"
        echo "🔗 https://pwabuilder.com"
        echo "✅ 免费生成Android APK"
        echo "✅ 支持Google Play发布"
        echo "✅ 自动优化性能"
        echo ""
        
        echo -e "${BLUE}推荐服务B: ApkBuilder.io${NC}"
        echo "🔗 https://apkbuilder.io"  
        echo "✅ 支持自定义图标"
        echo "✅ 无需技术知识"
        echo "✅ 直接下载APK"
        echo ""
        
        # 准备构建包
        echo -e "${YELLOW}📦 准备APK构建文件...${NC}"
        
        # 创建APK构建配置
        mkdir -p apk_build
        cp -r dist/* apk_build/
        
        cat > apk_build/app_config.json << 'EOF'
{
  "name": "幸运抽奖",
  "short_name": "抽奖",
  "description": "专业抽奖工具，支持概率控制",
  "version": "1.0.0",
  "package_name": "com.luckydraw.app",
  "orientation": "portrait",
  "theme_color": "#667eea",
  "background_color": "#764ba2",
  "icons": {
    "192": "icon-192.png",
    "512": "icon-512.png"
  }
}
EOF
        
        cd apk_build
        zip -r "../幸运抽奖_APK构建包.zip" .
        cd ..
        
        echo -e "${GREEN}✅ APK构建包已生成: 幸运抽奖_APK构建包.zip${NC}"
        echo ""
        echo -e "${PURPLE}🎯 构建APK步骤：${NC}"
        echo "1. 访问上述任一APK生成服务"
        echo "2. 上传 '幸运抽奖_APK构建包.zip'"
        echo "3. 设置应用名称和图标"
        echo "4. 点击'生成APK'按钮"
        echo "5. 下载APK文件到手机安装"
        echo ""
        
        read -p "是否自动打开PWABuilder网站？(y/n): " -r
        if [[ $REPLY =~ ^[Yy]$ ]] && [[ "$OSTYPE" == "darwin"* ]]; then
            open "https://pwabuilder.com"
        fi
        ;;
        
    4)
        echo -e "${BLUE}📖 查看详细说明...${NC}"
        if [ -f "APP_BUILD_SOLUTIONS.md" ]; then
            echo -e "${GREEN}✅ 详细文档: APP_BUILD_SOLUTIONS.md${NC}"
            if [[ "$OSTYPE" == "darwin"* ]]; then
                read -p "是否打开文档？(y/n): " -r
                if [[ $REPLY =~ ^[Yy]$ ]]; then
                    open "APP_BUILD_SOLUTIONS.md"
                fi
            fi
        else
            echo -e "${RED}❌ 文档未找到${NC}"
        fi
        ;;
        
    *)
        echo -e "${RED}❌ 无效选择${NC}"
        exit 1
        ;;
esac

echo ""
echo -e "${PURPLE}🎉 安装向导完成！${NC}"
echo ""
echo -e "${GREEN}💡 重要提醒：${NC}"
echo "- PWA安装后就是真正的APP"
echo "- 支持桌面图标启动"
echo "- 可以完全离线使用"
echo "- 体验与原生APP相同"
echo "- 数据保存在手机本地"