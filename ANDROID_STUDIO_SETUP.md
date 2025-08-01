# 🚀 Android Studio中安装Flutter SDK

## 方法1：创建新项目触发下载

1. **在Android Studio中**：
   - 点击 `File` → `New` → `New Flutter Project`
   - 选择 `Flutter Application`
   - 当提示 "Flutter SDK path" 时，点击 `Install SDK`
   - 选择安装路径：`/Users/gao/development/flutter`
   - 让Android Studio自动下载和配置

2. **下载完成后**：
   - 取消创建新项目（我们不需要新项目）
   - 回到我们的LuckyDraw项目

## 方法2：在设置中直接安装

1. **打开设置**：
   - `Android Studio` → `Preferences` (Mac)
   - 或 `File` → `Settings` (Windows/Linux)

2. **导航到Flutter设置**：
   - `Languages & Frameworks` → `Flutter`
   - 点击 `Flutter SDK path` 右边的文件夹图标
   - 选择 `Download SDK`

## 方法3：手动下载 (如果上述方法失败)

访问以下链接手动下载：
- **官方下载**: https://flutter.dev/docs/get-started/install/macos
- **备用链接**: https://storage.flutter-io.cn/flutter_infra_release/releases/stable/macos/flutter_macos_3.16.0-stable.zip

下载后解压到：`/Users/gao/development/flutter`

## ✅ 验证安装

打开终端运行：
```bash
export PATH="$PATH:/Users/gao/development/flutter/bin"
flutter --version
```

## 🎯 完成后回到项目

```bash
cd /Users/gao/Documents/小目标/LuckyDraw
./START_APP.sh
```