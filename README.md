# Flutter Demo 项目

这是一个用于学习 Flutter 跨平台开发的项目，支持以下平台：

- ✅ Android
- ✅ iOS  
- ✅ macOS
- ✅ Web

## 项目结构

```
flutterdemo/
├── lib/
│   └── main.dart          # 主入口文件
├── android/               # Android 平台配置
├── ios/                   # iOS 平台配置
├── macos/                 # macOS 平台配置
├── web/                   # Web 平台配置
├── pubspec.yaml          # 项目依赖配置
└── README.md             # 项目说明
```

## 环境要求

在运行此项目之前，请确保已安装以下工具：

1. **Flutter SDK** (3.0.0 或更高版本)
   - 📖 **详细安装指南**: 请查看 [INSTALL_FLUTTER.md](INSTALL_FLUTTER.md)
   - 下载地址: https://flutter.dev/docs/get-started/install
   - 运行 `flutter doctor` 检查环境配置
   
   **快速安装（如果已安装 Homebrew）：**
   ```bash
   brew install --cask flutter
   flutter doctor
   ```

2. **开发工具**:
   - **Android**: Android Studio 或 Android SDK
   - **iOS**: Xcode (仅 macOS)
   - **macOS**: Xcode (仅 macOS)
   - **Web**: Chrome 浏览器

## 快速开始

### 1. 安装依赖

```bash
flutter pub get
```

### 2. 运行项目

根据不同平台运行：

```bash
# Android
flutter run -d android

# iOS (仅 macOS)
flutter run -d ios

# macOS (仅 macOS)
flutter run -d macos

# Web
flutter run -d chrome
```

### 3. 构建发布版本

```bash
# Android APK
flutter build apk

# Android App Bundle
flutter build appbundle

# iOS (仅 macOS)
flutter build ios

# macOS (仅 macOS)
flutter build macos

# Web
flutter build web
```

## 项目功能

当前项目包含一个简单的计数器应用，演示了：

- Flutter 基本组件使用
- 状态管理
- Material Design 3 主题
- 跨平台 UI 适配

## 学习资源

- [Flutter 官方文档](https://flutter.dev/docs)
- [Flutter 中文网](https://flutter.cn/)
- [Dart 语言教程](https://dart.dev/guides)

## 注意事项

1. 首次运行前，请确保已运行 `flutter doctor` 并解决所有问题
2. iOS 和 macOS 开发需要 macOS 系统和 Xcode
3. **如果 `flutter doctor` 显示缺少 CocoaPods**，请查看 [INSTALL_COCOAPODS.md](INSTALL_COCOAPODS.md) 安装指南
4. Web 平台需要 Chrome 浏览器进行调试
5. Android 开发需要 Android Studio 或 Android SDK

## 许可证

此项目仅用于学习目的。
