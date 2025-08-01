# 🌐 无服务器部署指南

## 🎯 免费托管方案 (推荐)

### 方案1：GitHub Pages (完全免费) ⭐
```bash
# 1. 创建GitHub仓库
# 2. 上传dist目录内容
# 3. 启用GitHub Pages
# 访问：https://你的用户名.github.io/仓库名
```

**操作步骤：**
1. 访问 https://github.com 注册账号
2. 点击 "New repository"
3. 仓库名：`lucky-draw-app`
4. 勾选 "Public"
5. 上传 `dist` 目录中的所有文件
6. Settings → Pages → Source选择 "Deploy from a branch"
7. 几分钟后访问：`https://你的用户名.github.io/lucky-draw-app`

### 方案2：Netlify (拖拽部署) ⭐
```bash
# 1. 访问 netlify.com
# 2. 直接拖拽dist文件夹到页面
# 3. 自动生成链接
```

**操作步骤：**
1. 访问 https://netlify.com
2. 注册免费账号
3. 点击 "Sites" → "Deploy manually"
4. 将 `dist` 文件夹拖拽到页面
5. 立即获得在线地址：`https://随机名称.netlify.app`

### 方案3：Vercel (一键部署) ⭐
1. 访问 https://vercel.com
2. 连接GitHub账号
3. 导入仓库，自动部署

### 方案4：Firebase Hosting (Google免费)
1. 访问 https://firebase.google.com
2. 创建项目
3. 上传应用文件

---

## 📱 本地使用方案

### 方案A：直接打开文件 (部分功能)
```bash
# 直接双击 dist/index.html
# 或拖拽到浏览器
# ⚠️ PWA安装功能不可用，但抽奖功能正常
```

### 方案B：局域网共享
```bash
# 在dist目录运行：
python3 -m http.server 8080

# 手机连接同一WiFi，访问：
# http://你的电脑IP:8080
```

**查找电脑IP：**
- Mac: `ifconfig | grep inet`
- Windows: `ipconfig`

---

## 🚀 一键部署脚本

### 自动部署到GitHub Pages
```bash
#!/bin/bash
echo "🚀 自动部署到GitHub Pages..."

# 初始化git仓库
cd dist
git init
git add .
git commit -m "🎲 幸运抽奖应用首次部署"

# 添加远程仓库（替换为你的仓库地址）
git remote add origin https://github.com/你的用户名/lucky-draw-app.git

# 推送到gh-pages分支
git checkout -b gh-pages
git push -u origin gh-pages

echo "✅ 部署完成！访问：https://你的用户名.github.io/lucky-draw-app"
```

---

## 📋 快速部署步骤 (5分钟搞定)

### 最简单：Netlify拖拽部署
1. **打开** https://netlify.com
2. **注册** 免费账号
3. **拖拽** `dist` 文件夹到页面
4. **完成** 自动生成在线地址
5. **分享** 链接给朋友使用

### 推荐：GitHub Pages
1. **注册** GitHub账号
2. **创建** 新仓库 `lucky-draw-app`
3. **上传** `dist` 目录所有文件
4. **设置** → Pages → 启用
5. **访问** `https://你的用户名.github.io/lucky-draw-app`

---

## 📊 各方案对比

| 方案 | 免费额度 | 速度 | 难度 | PWA支持 |
|------|---------|------|------|---------|
| GitHub Pages | 无限 | 快 | 简单 | ✅ |
| Netlify | 100GB/月 | 很快 | 极简 | ✅ |
| Vercel | 100GB/月 | 很快 | 简单 | ✅ |
| 本地文件 | 无限制 | 最快 | 最简 | ❌ |

---

## 🎯 推荐流程

1. **立即测试**：双击 `dist/index.html` 本地体验
2. **快速上线**：Netlify拖拽部署，5分钟搞定
3. **长期使用**：GitHub Pages，稳定可靠
4. **分享使用**：发送在线链接给朋友

---

## 💡 使用提示

### 手机安装PWA：
- **Android**: Chrome浏览器 → 地址栏"安装"按钮
- **iPhone**: Safari → 分享 → "添加到主屏幕"

### 无网络使用：
- 安装PWA后支持离线使用
- 所有设置保存在本地
- 无需联网即可抽奖

---

## 🆘 如果遇到问题

1. **文件无法打开**：检查浏览器安全设置
2. **PWA无法安装**：确保通过HTTPS访问
3. **手机无法访问**：检查WiFi连接和防火墙
4. **部署失败**：检查文件完整性

**联系方式**：如需帮助可随时咨询

🎉 **总结：完全不需要自己的服务器，免费方案即可满足所有需求！**