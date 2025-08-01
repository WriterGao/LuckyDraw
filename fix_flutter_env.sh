#!/bin/bash

# 🛠️ Flutter环境修复脚本
# 使用国内镜像解决网络问题

RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
PURPLE='\033[0;35m'
NC='\033[0m'

echo -e "${PURPLE}🛠️ Flutter环境修复向导${NC}"
echo "================================="
echo ""

# 检查Flutter是否存在
if [ ! -d "$HOME/Documents/flutter" ]; then
    echo -e "${RED}❌ Flutter目录不存在${NC}"
    exit 1
fi

echo -e "${BLUE}🔧 正在设置Flutter国内镜像...${NC}"

# 设置Flutter镜像环境变量
export PUB_HOSTED_URL=https://pub.flutter-io.cn
export FLUTTER_STORAGE_BASE_URL=https://storage.flutter-io.cn

# 添加到shell配置文件
SHELL_CONFIG=""
if [[ $SHELL == *"zsh"* ]]; then
    SHELL_CONFIG="$HOME/.zshrc"
elif [[ $SHELL == *"bash"* ]]; then
    SHELL_CONFIG="$HOME/.bash_profile"
fi

if [ ! -z "$SHELL_CONFIG" ]; then
    echo ""
    echo -e "${YELLOW}📝 更新Shell配置...${NC}"
    
    # 备份原配置
    cp "$SHELL_CONFIG" "${SHELL_CONFIG}.backup.$(date +%Y%m%d_%H%M%S)"
    
    # 添加Flutter镜像配置
    cat >> "$SHELL_CONFIG" << 'EOF'

# Flutter 镜像配置 (国内加速)
export PUB_HOSTED_URL=https://pub.flutter-io.cn
export FLUTTER_STORAGE_BASE_URL=https://storage.flutter-io.cn
export PATH="$HOME/Documents/flutter/bin:$PATH"
EOF
    
    echo -e "${GREEN}✅ 已更新 $SHELL_CONFIG${NC}"
    source "$SHELL_CONFIG"
fi

echo ""
echo -e "${BLUE}🌐 测试网络连接...${NC}"

# 测试各个镜像源
echo "测试 Flutter镜像:"
curl -s --connect-timeout 5 https://storage.flutter-io.cn > /dev/null
if [ $? -eq 0 ]; then
    echo -e "  ✅ Flutter镜像连接正常"
else
    echo -e "  ❌ Flutter镜像连接失败"
fi

echo "测试 Pub镜像:"
curl -s --connect-timeout 5 https://pub.flutter-io.cn > /dev/null
if [ $? -eq 0 ]; then
    echo -e "  ✅ Pub镜像连接正常"
else
    echo -e "  ❌ Pub镜像连接失败"
fi

echo ""
echo -e "${YELLOW}🔄 重新初始化Flutter...${NC}"

# 切换到Flutter目录
cd "$HOME/Documents/flutter"

# 清理缓存
echo "清理Flutter缓存..."
rm -rf bin/cache/dart-sdk 2>/dev/null

# 尝试重新下载Dart SDK
echo ""
echo -e "${BLUE}📥 重新下载Dart SDK...${NC}"
echo "使用镜像源: $FLUTTER_STORAGE_BASE_URL"

./bin/flutter --version

echo ""
if [ $? -eq 0 ]; then
    echo -e "${GREEN}🎉 Flutter环境修复成功！${NC}"
    echo ""
    echo -e "${BLUE}📋 验证安装:${NC}"
    ./bin/flutter doctor
    echo ""
    echo -e "${PURPLE}🚀 现在可以构建APP了！${NC}"
    echo "运行命令: cd ~/Documents/小目标/LuckyDraw && flutter build apk"
else
    echo -e "${RED}❌ Flutter修复失败${NC}"
    echo ""
    echo -e "${YELLOW}🔄 尝试备用方案...${NC}"
    
    # 备用方案1: 手动下载Dart SDK
    echo ""
    echo -e "${BLUE}方案1: 手动下载Dart SDK${NC}"
    echo "访问: https://dart.dev/get-dart/archive"
    echo "下载: Dart SDK for macOS"
    echo "解压到: $HOME/Documents/flutter/bin/cache/"
    echo ""
    
    # 备用方案2: 使用国内其他镜像
    echo -e "${BLUE}方案2: 尝试清华镜像${NC}"
    export FLUTTER_STORAGE_BASE_URL=https://mirrors.tuna.tsinghua.edu.cn/flutter
    export PUB_HOSTED_URL=https://mirrors.tuna.tsinghua.edu.cn/dart-pub
    
    echo "设置清华镜像..."
    ./bin/flutter --version
    
    if [ $? -eq 0 ]; then
        echo -e "${GREEN}✅ 清华镜像成功！${NC}"
    else
        echo -e "${YELLOW}⚠️ 建议使用在线APK构建服务${NC}"
        echo "运行: ./install_to_phone.sh"
        echo "选择方案3: 生成APK安装包"
    fi
fi

echo ""
echo -e "${PURPLE}📋 下一步操作:${NC}"
echo "1. 验证Flutter: flutter doctor"
echo "2. 构建Android APK: flutter build apk"
echo "3. 构建iOS (需要Mac+Xcode): flutter build ios"
echo "4. 如果还有问题，使用在线构建: ./install_to_phone.sh"