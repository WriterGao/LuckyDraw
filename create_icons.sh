#!/bin/bash

# 🎨 幸运抽奖 - 图标生成脚本

echo "🎨 生成幸运抽奖应用图标..."

# 创建SVG图标
cat > app_icon.svg << 'EOF'
<svg width="512" height="512" xmlns="http://www.w3.org/2000/svg">
  <defs>
    <linearGradient id="bg" x1="0%" y1="0%" x2="100%" y2="100%">
      <stop offset="0%" style="stop-color:#667eea;stop-opacity:1" />
      <stop offset="50%" style="stop-color:#764ba2;stop-opacity:1" />
      <stop offset="100%" style="stop-color:#f093fb;stop-opacity:1" />
    </linearGradient>
    <linearGradient id="card" x1="0%" y1="0%" x2="100%" y2="100%">
      <stop offset="0%" style="stop-color:#ff6b6b;stop-opacity:1" />
      <stop offset="100%" style="stop-color:#feca57;stop-opacity:1" />
    </linearGradient>
  </defs>
  
  <!-- 背景 -->
  <rect width="512" height="512" fill="url(#bg)" rx="100"/>
  
  <!-- 卡片组 -->
  <g transform="translate(128,150)">
    <!-- 第一张卡 -->
    <rect x="0" y="0" width="80" height="120" fill="url(#card)" rx="10" opacity="0.9"/>
    <text x="40" y="70" font-family="Arial" font-size="48" fill="white" text-anchor="middle" font-weight="bold">1</text>
    
    <!-- 第二张卡 -->
    <rect x="60" y="-10" width="80" height="120" fill="#4834d4" rx="10" opacity="0.9"/>
    <text x="100" y="60" font-family="Arial" font-size="48" fill="white" text-anchor="middle" font-weight="bold">?</text>
    
    <!-- 第三张卡 -->
    <rect x="120" y="0" width="80" height="120" fill="#00d2d3" rx="10" opacity="0.9"/>
    <text x="160" y="70" font-family="Arial" font-size="48" fill="white" text-anchor="middle" font-weight="bold">?</text>
    
    <!-- 第四张卡 -->
    <rect x="180" y="-10" width="80" height="120" fill="#ff9ff3" rx="10" opacity="0.9"/>
    <text x="220" y="60" font-family="Arial" font-size="48" fill="white" text-anchor="middle" font-weight="bold">?</text>
  </g>
  
  <!-- 星星装饰 -->
  <g fill="white" opacity="0.8">
    <polygon points="100,100 105,115 120,115 108,125 113,140 100,130 87,140 92,125 80,115 95,115" />
    <polygon points="400,120 403,128 412,128 405,133 408,142 400,137 392,142 395,133 388,128 397,128" />
    <polygon points="420,380 423,388 432,388 425,393 428,402 420,397 412,402 415,393 408,388 417,388" />
    <polygon points="80,380 83,388 92,388 85,393 88,402 80,397 72,402 75,393 68,388 77,388" />
  </g>
  
  <!-- 标题 -->
  <text x="256" y="420" font-family="Arial" font-size="36" fill="white" text-anchor="middle" font-weight="bold">幸运抽奖</text>
</svg>
EOF

echo "✅ SVG图标已创建: app_icon.svg"

# 检查是否有ImageMagick
if command -v convert &> /dev/null; then
    echo "🔄 转换为PNG格式..."
    
    # 生成各种尺寸的PNG图标
    convert app_icon.svg -resize 16x16 icon-16.png
    convert app_icon.svg -resize 32x32 icon-32.png  
    convert app_icon.svg -resize 192x192 icon-192.png
    convert app_icon.svg -resize 512x512 icon-512.png
    
    echo "✅ PNG图标生成完成:"
    echo "   📁 icon-16.png (16x16)"
    echo "   📁 icon-32.png (32x32)" 
    echo "   📁 icon-192.png (192x192)"
    echo "   📁 icon-512.png (512x512)"
    
elif command -v sips &> /dev/null; then
    echo "🔄 使用macOS sips转换..."
    
    # 先转换为大尺寸PNG
    /usr/bin/qlmanage -t -s 512 -o . app_icon.svg
    mv app_icon.svg.png icon-512.png
    
    # 缩放为其他尺寸
    sips -z 192 192 icon-512.png --out icon-192.png
    sips -z 32 32 icon-512.png --out icon-32.png
    sips -z 16 16 icon-512.png --out icon-16.png
    
    echo "✅ PNG图标生成完成"
    
else
    echo "⚠️  请安装ImageMagick或在macOS上使用系统工具:"
    echo "   方法1: brew install imagemagick"
    echo "   方法2: 手动转换SVG到PNG"
    echo ""
    echo "📝 或使用在线工具:"
    echo "   - https://svgtopng.com/"
    echo "   - https://convertio.co/svg-png/"
    echo ""
    echo "🎯 需要生成的尺寸:"
    echo "   - icon-16.png (16x16)"
    echo "   - icon-32.png (32x32)"
    echo "   - icon-192.png (192x192)" 
    echo "   - icon-512.png (512x512)"
fi

echo ""
echo "🎉 图标创建完成！"