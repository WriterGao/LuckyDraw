# 🚀 快速测试方案

## 方案1：在线测试 (推荐) 
访问：https://dartpad.dev/
1. 复制项目代码到DartPad
2. 立即在浏览器中测试

## 方案2：本地Flutter安装 (最佳体验)

### 快速安装方法：
```bash
# 方法1：使用官方安装脚本 (推荐)
curl -fsSL https://flutter.dev/setup-script | bash

# 方法2：手动下载 (如果网络问题)
# 1. 访问：https://flutter.dev/docs/get-started/install/macos
# 2. 下载Flutter SDK压缩包
# 3. 解压到 ~/flutter 目录
# 4. 添加到PATH: export PATH="$PATH:~/flutter/bin"
```

### 快速测试：
```bash
# 进入项目目录
cd /Users/gao/Documents/小目标/LuckyDraw

# 安装依赖
flutter pub get

# 运行在Chrome (Web版)
flutter run -d chrome

# 或运行在模拟器
flutter run
```

## 方案3：使用Android Studio模拟器

1. 下载Android Studio
2. 安装Flutter插件
3. 创建虚拟设备
4. 运行项目

## 方案4：真机测试

### Android:
1. 开启开发者模式
2. 开启USB调试
3. 连接电脑
4. `flutter run`

### iOS:
1. 需要Xcode和开发者账号
2. 连接iPhone
3. 信任开发者证书
4. `flutter run`

---

## 🎯 功能测试清单

运行成功后，测试这些功能：

✅ **基础功能**
- [ ] 翻开5张卡片
- [ ] 查看1-5数字显示
- [ ] 点击重新开始

✅ **设置功能**  
- [ ] 点击"设置"按钮 → 看到虚假页面
- [ ] 星星图标连续点击10次
- [ ] 输入密码：123456
- [ ] 进入真实设置页面

✅ **概率设置**
- [ ] 调整各数字概率
- [ ] 保存设置
- [ ] 测试概率是否生效

---

## 💡 推荐测试流程

1. **先用在线版本快速体验**
2. **再安装本地环境深度测试**
3. **最后打包发布到手机**