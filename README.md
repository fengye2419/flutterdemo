# 学生个性化学习平台

一个功能完整的跨平台学习应用，支持 Android、iOS、macOS 和 Web 平台。提供个性化学习推荐、进度跟踪、练习题库、成就系统等核心功能。

## 平台支持

- ✅ Android
- ✅ iOS  
- ✅ macOS
- ✅ Web

## 核心功能

### 1. 用户系统
- 用户注册/登录（本地模拟）
- 个人资料管理
- 学习偏好设置

### 2. 学习内容管理
- 多学科课程分类（数学、语文、英语、科学、历史等）
- 课程详情和章节浏览
- 学习资源（文本内容、知识点）
- 课程搜索和筛选

### 3. 学习进度跟踪
- 课程完成度统计
- 知识点掌握情况
- 学习时长记录
- 连续学习天数统计

### 4. 个性化推荐系统
- 基于学习进度的内容推荐
- 基于薄弱知识点的强化推荐
- 智能学习路径规划
- 难度自适应调整

### 5. 练习题库
- 多种题型（选择题、多选题、填空题、判断题）
- 答题记录和错题本
- 练习统计（正确率、用时）
- 知识点关联

### 6. 学习报告与分析
- 学习数据可视化
- 学习趋势分析
- 学习建议生成

### 7. 成就系统
- 学习里程碑
- 徽章收集
- 学习连续天数奖励
- 成就进度跟踪

## 项目结构

```
lib/
├── main.dart                    # 应用入口
├── models/                      # 数据模型
│   ├── user.dart               # 用户模型
│   ├── course.dart             # 课程模型
│   ├── lesson.dart             # 课程章节模型
│   ├── question.dart           # 题目模型
│   ├── progress.dart           # 学习进度模型
│   └── achievement.dart        # 成就模型
├── services/                    # 业务逻辑层
│   ├── auth_service.dart       # 认证服务
│   ├── course_service.dart     # 课程服务
│   ├── progress_service.dart   # 进度服务
│   ├── recommendation_service.dart  # 推荐服务
│   └── storage_service.dart    # 存储服务
├── providers/                   # 状态管理
│   ├── auth_provider.dart
│   ├── course_provider.dart
│   ├── progress_provider.dart
│   └── theme_provider.dart
├── screens/                     # 页面
│   ├── auth/                   # 认证页面
│   ├── home/                   # 主页
│   ├── course/                 # 课程页面
│   ├── practice/               # 练习页面
│   ├── progress/               # 进度页面
│   └── profile/                # 个人中心
├── widgets/                     # 可复用组件
│   ├── course_card.dart
│   ├── progress_chart.dart
│   ├── achievement_badge.dart
│   └── question_widget.dart
├── utils/                       # 工具类
│   ├── constants.dart
│   ├── theme.dart
│   └── mock_data.dart          # 模拟数据生成
└── routes/                      # 路由配置
    └── app_router.dart
```

## 技术栈

- **框架**: Flutter 3.0+
- **状态管理**: Provider
- **路由导航**: go_router
- **本地存储**: SQLite (sqflite) + SharedPreferences
- **图表**: fl_chart
- **UI设计**: Material Design 3

## 环境要求

在运行此项目之前，请确保已安装以下工具：

1. **Flutter SDK** (3.0.0 或更高版本)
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

## 使用说明

### 首次使用

1. 启动应用后，进入登录页面
2. 点击"注册"创建新账号，或使用任意邮箱和密码登录（演示模式）
3. 登录成功后进入主页，可以浏览推荐课程

### 主要功能

- **首页**: 查看学习统计、推荐课程
- **课程**: 浏览所有课程，按分类筛选，搜索课程
- **进度**: 查看学习进度、统计数据
- **我的**: 个人资料、成就、设置

### 学习流程

1. 在课程列表中选择感兴趣的课程
2. 查看课程详情和章节列表
3. 进入章节学习内容
4. 完成学习后可以开始练习
5. 查看练习结果和学习进度

## 数据存储

项目采用混合数据存储模式：

- **本地存储 (SQLite)**: 用户信息、学习进度、答题记录、成就数据
- **模拟数据**: 课程内容、题库数据（可在 `lib/utils/mock_data.dart` 中修改）

## 主题和个性化

- 支持浅色/深色模式
- 支持跟随系统主题
- Material Design 3 设计规范
- 响应式布局，适配不同屏幕尺寸

## 开发说明

### 添加新课程

在 `lib/utils/mock_data.dart` 中的 `generateCourses()` 方法中添加新课程数据。

### 自定义推荐算法

修改 `lib/services/recommendation_service.dart` 中的推荐逻辑。

### 扩展成就系统

在 `lib/utils/mock_data.dart` 中的 `generateAchievements()` 方法中添加新成就。

## 注意事项

1. 首次运行前，请确保已运行 `flutter doctor` 并解决所有问题
2. iOS 和 macOS 开发需要 macOS 系统和 Xcode
3. Web 平台需要 Chrome 浏览器进行调试
4. Android 开发需要 Android Studio 或 Android SDK
5. 当前版本使用模拟数据，所有数据存储在本地

## 后续扩展方向

- 接入真实后端 API
- 添加在线视频播放功能
- 社交功能（学习小组、讨论区）
- AI 智能问答助手
- 离线下载功能
- 多语言支持

## 学习资源

- [Flutter 官方文档](https://flutter.dev/docs)
- [Flutter 中文网](https://flutter.cn/)
- [Dart 语言教程](https://dart.dev/guides)
- [Provider 状态管理](https://pub.dev/packages/provider)

## 许可证

此项目仅用于学习目的。
