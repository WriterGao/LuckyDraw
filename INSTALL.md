# 快速安装指南

## 📱 抽奖APP安装步骤

### 1️⃣ 安装Flutter开发环境

#### Mac用户 (推荐使用Homebrew):
```bash
# 安装Homebrew (如果还没有)
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"

# 安装Flutter
brew install flutter

# 验证安装
flutter doctor
```

#### 手动安装Flutter:
```bash
# 下载Flutter SDK
cd ~/development
git clone https://github.com/flutter/flutter.git -b stable

# 添加到PATH
echo 'export PATH="$PATH:$HOME/development/flutter/bin"' >> ~/.zshrc
source ~/.zshrc

# 验证安装
flutter doctor
```

### 2️⃣ 配置开发环境

#### 安装必要工具:
```bash
# 安装Android Studio (用于Android开发)
brew install --cask android-studio

# 安装VS Code (推荐编辑器)
brew install --cask visual-studio-code

# 安装Xcode (用于iOS开发，仅Mac)
# 从App Store安装Xcode
```

#### 配置Android环境:
1. 打开Android Studio
2. 安装Android SDK和模拟器
3. 运行 `flutter doctor` 检查配置

### 3️⃣ 运行项目

```bash
# 进入项目目录
cd LuckyDraw

# 安装依赖
flutter pub get

# 检查设备
flutter devices

# 运行应用 (选择设备)
flutter run

# 或指定设备运行
flutter run -d android
flutter run -d ios
```

### 4️⃣ 构建发布版本

#### Android APK:
```bash
flutter build apk --release
# APK文件位置: build/app/outputs/flutter-apk/app-release.apk
```

#### iOS App (需要Apple开发者账号):
```bash
flutter build ios --release
# 然后在Xcode中打开ios/Runner.xcworkspace进行签名和发布
```

### 5️⃣ 鸿蒙打包 (可选)

1. 下载DevEco Studio
2. 安装鸿蒙SDK
3. 配置flutter_harmony插件
4. 构建鸿蒙应用

---

## 🚀 快速测试

运行以下命令快速测试应用:

```bash
# 安装依赖
flutter pub get

# 运行在Chrome (调试用)
flutter run -d chrome

# 检查是否有问题
flutter analyze
```

## ❓ 常见问题解决

### Flutter doctor 报错:
```bash
# Android license问题
flutter doctor --android-licenses

# iOS开发证书问题
sudo xcode-select --switch /Applications/Xcode.app/Contents/Developer
```

### 依赖安装失败:
```bash
# 清理缓存
flutter clean
flutter pub cache repair
flutter pub get
```

### 设备检测不到:
```bash
# 启用开发者模式 (Android)
# USB调试模式开启
# 信任计算机 (iOS)

# 重新检查设备
flutter devices
```

---

## 🎯 下一步

1. ✅ 安装Flutter环境
2. ✅ 运行项目
3. ✅ 测试抽奖功能
4. ✅ 尝试管理员设置 (密码: 123456)
5. ✅ 构建发布版本

**祝您使用愉快！🎉**