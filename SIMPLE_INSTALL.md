# 🚀 最简单的Flutter安装方法

## 方法1：Android Studio自动下载 (推荐)

1. **在Android Studio Flutter设置页面**：
   - 点击"Flutter SDK path"右边的"..."按钮
   - 选择或创建目录：`/Users/gao/development/flutter`
   - 如果有"Download SDK"按钮，直接点击下载

## 方法2：手动下载 (备用)

### 下载链接：
**选择任一链接下载：**

🔗 **官方下载** (推荐)：
https://docs.flutter.dev/get-started/install/macos

🔗 **直接下载链接**：
- Apple Silicon: https://storage.googleapis.com/flutter_infra_release/releases/stable/macos/flutter_macos_arm64_3.16.0-stable.zip
- Intel Mac: https://storage.googleapis.com/flutter_infra_release/releases/stable/macos/flutter_macos_3.16.0-stable.zip

### 安装步骤：
```bash
# 1. 下载完成后，解压到指定目录
cd ~/development
unzip ~/Downloads/flutter_macos*.zip

# 2. 在Android Studio中设置路径
# Flutter SDK path: /Users/gao/development/flutter

# 3. 添加到系统PATH
echo 'export PATH="$PATH:/Users/gao/development/flutter/bin"' >> ~/.zshrc
source ~/.zshrc

# 4. 验证安装
flutter doctor

# 5. 运行我们的项目
cd /Users/gao/Documents/小目标/LuckyDraw
flutter pub get
flutter run -d chrome
```

## 方法3：临时解决方案

如果上述方法都有问题，可以：
1. 请朋友帮忙下载Flutter SDK
2. 使用手机热点下载
3. 或者我们先用Web演示版

---

## ✅ 下一步

Flutter安装完成后运行：
```bash
./START_APP.sh
```

选择"1"在Chrome中运行，就能看到美观的抽奖界面了！