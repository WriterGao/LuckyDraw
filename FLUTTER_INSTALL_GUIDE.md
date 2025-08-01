# 🚀 Flutter安装完整指南

## 📥 第一步：下载Flutter SDK

### 方法1：官方下载 (国外用户)
访问：https://flutter.dev/docs/get-started/install/macos
- **Apple Silicon Mac**: 下载 `flutter_macos_arm64_3.16.0-stable.zip`
- **Intel Mac**: 下载 `flutter_macos_3.16.0-stable.zip`

### 方法2：国内镜像 (推荐国内用户)
**清华大学镜像**：https://mirrors.tuna.tsinghua.edu.cn/flutter/
```bash
# 直接下载命令 (选择对应版本)
curl -o ~/Downloads/flutter_macos.zip https://mirrors.tuna.tsinghua.edu.cn/flutter/flutter_macos_3.16.0-stable.zip
```

## 📦 第二步：解压安装

```bash
# 进入开发目录
cd ~/development

# 解压Flutter (假设下载到Downloads目录)
unzip ~/Downloads/flutter_macos*.zip

# 检查是否解压成功
ls -la flutter/
```

## 🔧 第三步：设置环境变量

```bash
# 添加Flutter到PATH
echo 'export PATH="$PATH:$HOME/development/flutter/bin"' >> ~/.zshrc

# 重新加载配置
source ~/.zshrc

# 验证安装
flutter --version
```

## ⚙️ 第四步：配置开发环境

```bash
# 运行Flutter诊断
flutter doctor

# 同意Android licenses
flutter doctor --android-licenses

# 安装缺失的依赖
# 按照flutter doctor的提示安装
```

## 🚀 第五步：运行我们的抽奖项目

```bash
# 回到项目目录
cd /Users/gao/Documents/小目标/LuckyDraw

# 安装项目依赖
flutter pub get

# 检查可用设备
flutter devices

# 运行项目 (Web版最简单)
flutter run -d chrome

# 或运行在Android模拟器
flutter run
```

---

## 🔍 故障排除

### 如果flutter命令找不到：
```bash
# 检查PATH设置
echo $PATH | grep flutter

# 手动添加PATH
export PATH="$PATH:$HOME/development/flutter/bin"

# 重启终端后再试
```

### 如果下载速度太慢：
1. 使用迅雷等下载工具下载zip文件
2. 或者请朋友帮忙下载
3. 使用手机热点可能网络更好

### 如果Android相关报错：
```bash
# 安装Android Studio
brew install --cask android-studio

# 或者先只测试Web版本
flutter run -d chrome
```

---

## 📱 快速测试步骤

**下载完成后执行：**

1. `cd ~/development && unzip ~/Downloads/flutter*.zip`
2. `echo 'export PATH="$PATH:$HOME/development/flutter/bin"' >> ~/.zshrc`
3. `source ~/.zshrc`
4. `flutter --version`
5. `cd /Users/gao/Documents/小目标/LuckyDraw`
6. `flutter pub get`
7. `flutter run -d chrome`

**恭喜！你的抽奖应用就运行起来了！🎉**