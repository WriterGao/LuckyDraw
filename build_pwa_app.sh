#!/bin/bash

# 🚀 幸运抽奖 PWA 应用打包脚本
# 生成可安装到手机和电脑的Web应用

set -e

RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
PURPLE='\033[0;35m'
NC='\033[0m'

echo -e "${PURPLE}🎲 幸运抽奖 PWA 应用打包${NC}"
echo "=================================="

# 创建发布目录
DIST_DIR="./dist"
rm -rf "$DIST_DIR"
mkdir -p "$DIST_DIR"

echo -e "${YELLOW}📦 复制应用文件...${NC}"

# 复制核心文件
cp test_flutter.html "$DIST_DIR/index.html"
cp manifest.json "$DIST_DIR/"
cp sw.js "$DIST_DIR/"

# 复制图标文件
cp icon-*.png "$DIST_DIR/" 2>/dev/null || echo "⚠️  部分图标文件未找到"

# 创建.well-known目录用于PWA配置
mkdir -p "$DIST_DIR/.well-known"

# 创建assetlinks.json (用于Android TWA)
cat > "$DIST_DIR/.well-known/assetlinks.json" << 'EOF'
[
  {
    "relation": ["delegate_permission/common.handle_all_urls"],
    "target": {
      "namespace": "android_app",
      "package_name": "com.luckydraw.app",
      "sha256_cert_fingerprints": []
    }
  }
]
EOF

# 创建apple-app-site-association (用于iOS Universal Links)
cat > "$DIST_DIR/.well-known/apple-app-site-association" << 'EOF'
{
  "applinks": {
    "apps": [],
    "details": [
      {
        "appID": "TEAMID.com.luckydraw.app",
        "paths": ["*"]
      }
    ]
  }
}
EOF

# 创建robots.txt
cat > "$DIST_DIR/robots.txt" << 'EOF'
User-agent: *
Allow: /

Sitemap: https://yourdomain.com/sitemap.xml
EOF

# 创建sitemap.xml
cat > "$DIST_DIR/sitemap.xml" << 'EOF'
<?xml version="1.0" encoding="UTF-8"?>
<urlset xmlns="http://www.sitemaps.org/schemas/sitemap/0.9">
  <url>
    <loc>https://yourdomain.com/</loc>
    <lastmod>2024-01-01</lastmod>
    <changefreq>monthly</changefreq>
    <priority>1.0</priority>
  </url>
</urlset>
EOF

# 创建README文件
cat > "$DIST_DIR/README.md" << 'EOF'
# 🎲 幸运抽奖 PWA 应用

这是一个可以安装到手机桌面的Web应用（PWA）。

## 📱 安装方法

### Android 手机:
1. 用Chrome浏览器打开应用
2. 点击地址栏右侧的"安装"按钮
3. 或点击浏览器菜单 → "添加到主屏幕"

### iPhone:
1. 用Safari浏览器打开应用  
2. 点击分享按钮（方框向上箭头）
3. 选择"添加到主屏幕"

### 电脑:
1. 用Chrome浏览器打开应用
2. 地址栏右侧会出现安装图标
3. 点击安装即可添加到桌面

## ✨ 应用特性

- 📱 可安装到设备桌面，像原生应用一样使用
- 🔄 支持离线使用
- 🎯 完整的概率控制功能
- 💾 本地数据存储
- 🎨 美观的界面设计

## 🎮 使用说明

1. **基础抽奖**: 点击5张卡片进行翻牌
2. **管理员模式**: 星星图标连续点击10次
3. **密码**: 123456
4. **概率设置**: 可精确控制每个位置每个数字的概率

享受抽奖乐趣！🎉
EOF

# 创建部署脚本
cat > "$DIST_DIR/deploy.sh" << 'EOF'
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
EOF

chmod +x "$DIST_DIR/deploy.sh"

# 创建安装指南
cat > "$DIST_DIR/INSTALL_GUIDE.txt" << 'EOF'
📱 幸运抽奖 PWA 应用安装指南
==========================

🎯 什么是PWA？
Progressive Web App（渐进式Web应用）是一种可以安装到设备桌面的Web应用，
使用体验接近原生应用，但无需通过应用商店下载。

📲 安装步骤：

【Android 安装】
1. 打开Chrome浏览器
2. 访问应用网址
3. 点击地址栏的"安装"按钮
4. 或点击菜单 → "添加到主屏幕"
5. 应用图标会出现在桌面

【iPhone 安装】  
1. 打开Safari浏览器
2. 访问应用网址
3. 点击底部分享按钮 📤
4. 选择"添加到主屏幕"
5. 点击"添加"确认

【电脑安装】
1. 打开Chrome浏览器
2. 访问应用网址  
3. 地址栏右侧出现安装图标
4. 点击安装到桌面

🌐 本地部署：
1. 运行 ./deploy.sh 启动本地服务器
2. 浏览器访问 http://localhost:8080
3. 手机连接同一WiFi，访问 http://电脑IP:8080

☁️ 在线部署：
可以将dist目录上传到：
- GitHub Pages
- Netlify  
- Vercel
- 任何Web服务器

✨ 优势：
- 无需应用商店审核
- 跨平台兼容
- 自动更新
- 支持离线使用
- 占用空间小

🎮 使用提示：
- 星星图标连续点击10次进入管理员模式
- 密码：123456
- 可以精确控制抽奖概率
- 所有设置保存在本地

问题反馈：support@luckydraw.com
EOF

# 计算文件大小
TOTAL_SIZE=$(du -sh "$DIST_DIR" | cut -f1)

echo -e "${GREEN}✅ PWA应用打包完成！${NC}"
echo "=================================="
echo -e "${BLUE}📁 输出目录: $DIST_DIR${NC}"
echo -e "${BLUE}📊 总大小: $TOTAL_SIZE${NC}"
echo ""
echo -e "${YELLOW}📋 包含文件:${NC}"
ls -la "$DIST_DIR" | grep -v "^total" | awk '{print "   📄 " $9 " (" $5 " bytes)"}'
echo ""
echo -e "${GREEN}🚀 快速启动:${NC}"
echo "1. cd $DIST_DIR"  
echo "2. ./deploy.sh"
echo "3. 浏览器访问 http://localhost:8080"
echo ""
echo -e "${PURPLE}📱 在手机上安装:${NC}"
echo "1. 手机浏览器访问应用地址"
echo "2. 添加到主屏幕"
echo "3. 像原生应用一样使用"
echo ""
echo -e "${BLUE}☁️  部署到服务器:${NC}"
echo "将 $DIST_DIR 目录内容上传到Web服务器即可"
echo ""
echo -e "${GREEN}🎉 PWA应用构建成功！${NC}"

# 自动打开目录
if [[ "$OSTYPE" == "darwin"* ]]; then
    open "$DIST_DIR"
fi

# 询问是否立即启动
echo ""
read -p "是否立即启动本地服务器进行测试？(y/n): " -r
if [[ $REPLY =~ ^[Yy]$ ]]; then
    cd "$DIST_DIR"
    ./deploy.sh
fi