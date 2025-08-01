# 📱 三平台APP打包完整指南

## 🎯 目标平台
- 📱 **iOS**: .ipa 安装包
- 🤖 **Android**: .apk 安装包  
- 🦋 **鸿蒙**: .hap 安装包

---

## 📋 打包前准备

### 1. 环境要求
- ✅ macOS (已有)
- ✅ Xcode (已安装)
- ✅ Android Studio (已安装)
- ⚠️ Flutter SDK (需修复)
- ⚠️ DevEco Studio (鸿蒙开发环境)

### 2. 开发者账号需求
- **iOS**: Apple Developer Account ($99/年)
- **Android**: Google Play Console ($25一次性)
- **鸿蒙**: 华为开发者账号 (免费)

---

## 🔧 环境修复步骤

### 第一步：修复Flutter环境
```bash
# 下载完整Flutter SDK (约300MB)
# 方法1: 官方下载
curl -o ~/Downloads/flutter_macos_stable.zip https://storage.googleapis.com/flutter_infra_release/releases/stable/macos/flutter_macos_3.16.0-stable.zip

# 方法2: 国内镜像 (推荐)
# 手动用浏览器下载：https://mirrors.tuna.tsinghua.edu.cn/flutter/

# 安装
cd /Users/gao/Documents
rm -rf flutter
unzip ~/Downloads/flutter_macos_*.zip
export PATH="$PATH:/Users/gao/Documents/flutter/bin"
flutter doctor
```

### 第二步：安装DevEco Studio (鸿蒙)
```bash
# 下载地址: https://developer.harmonyos.com/cn/develop/deveco-studio
# 或直接下载: DevEco-Studio-4.0.dmg
```

---

## 📦 各平台打包命令

### 🍎 iOS打包
```bash
cd /Users/gao/Documents/小目标/LuckyDraw

# 安装依赖
flutter pub get

# 构建iOS应用
flutter build ios --release

# 通过Xcode打包签名
open ios/Runner.xcworkspace
# 在Xcode中: Product -> Archive -> Distribute App
```

### 🤖 Android打包
```bash
cd /Users/gao/Documents/小目标/LuckyDraw

# 安装依赖
flutter pub get

# 构建APK (通用版本)
flutter build apk --release

# 构建App Bundle (推荐，Google Play)
flutter build appbundle --release

# 输出位置:
# APK: build/app/outputs/flutter-apk/app-release.apk
# Bundle: build/app/outputs/bundle/release/app-release.aab
```

### 🦋 鸿蒙打包
```bash
# 需要DevEco Studio和鸿蒙SDK
# 1. 在DevEco Studio中导入Flutter项目
# 2. 添加鸿蒙目标平台
# 3. 使用鸿蒙编译工具链构建.hap文件

# 或使用flutter_harmony插件:
flutter pub add flutter_harmony
flutter build harmony --release
```

---

## 🚀 一键打包脚本

### 自动化打包脚本
```bash
#!/bin/bash
echo "🚀 开始三平台打包..."

# 检查环境
flutter doctor

# 清理
flutter clean
flutter pub get

# Android打包
echo "📱 构建Android APK..."
flutter build apk --release --split-per-abi
echo "✅ Android APK: build/app/outputs/flutter-apk/"

# iOS打包 (需要手动在Xcode中完成签名)
echo "🍎 构建iOS应用..."
flutter build ios --release --no-codesign
echo "⚠️ iOS需要在Xcode中手动签名和导出"

# App Bundle
echo "📦 构建Android App Bundle..."
flutter build appbundle --release
echo "✅ App Bundle: build/app/outputs/bundle/release/"

echo "🎉 打包完成！"
```

---

## 📁 输出文件位置

打包完成后，安装包位置：

### Android
- **APK文件**: `build/app/outputs/flutter-apk/app-release.apk`
- **App Bundle**: `build/app/outputs/bundle/release/app-release.aab`
- **分架构APK**: `build/app/outputs/flutter-apk/app-arm64-v8a-release.apk`

### iOS  
- **App文件**: `build/ios/Release-iphoneos/Runner.app`
- **IPA文件**: 需要通过Xcode Archive导出

### 鸿蒙
- **HAP文件**: 通过DevEco Studio导出

---

## ⚠️ 常见问题解决

### Flutter环境问题
```bash
# 清理Flutter缓存
flutter clean
flutter pub cache repair

# 重新获取依赖
flutter pub get

# 检查环境
flutter doctor -v
```

### 签名问题
- **Android**: 需要生成keystore签名文件
- **iOS**: 需要Apple开发者证书
- **鸿蒙**: 需要华为签名证书

### 网络问题
```bash
# 设置Flutter镜像 (中国用户)
export PUB_HOSTED_URL=https://pub.flutter-io.cn
export FLUTTER_STORAGE_BASE_URL=https://storage.flutter-io.cn
```

---

## 📊 预计输出大小

- **Android APK**: ~15-25MB
- **iOS IPA**: ~20-30MB  
- **鸿蒙HAP**: ~18-28MB

---

## 🎯 下一步

1. 修复Flutter环境
2. 运行打包脚本
3. 手动处理iOS签名
4. 安装DevEco Studio处理鸿蒙
5. 测试各平台安装包