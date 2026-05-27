# CampusLab

CampusLab 是一个校园实验室预约 App 原型，面向学生、教师和管理员，覆盖实验室浏览、预约申请、教师审核、扫码签到、使用反馈和消息通知等流程。

## Features

- 学生端：实验室浏览、预约、我的预约、扫码签到、使用反馈、消息通知
- 教师端：预约审核、审核记录、教师消息
- 管理端：预约概览、实验室状态、设备管理、公告管理、违约规则配置
- 本地 mock 数据，不依赖后端服务

## Tech Stack

- Flutter
- Dart
- Android
- Web / Chrome

## Project Structure

```text
lib/
  main.dart
android/
ios/
web/
macos/
linux/
windows/
.claude/
  prdv2.0-1.md
  CampusLab v4.html
```

> `.claude/` 中的 PRD 和 HTML 原型是产品与设计参考资料。

## Getting Started

安装依赖：

```bash
flutter pub get
```

检查环境：

```bash
flutter doctor
```

运行到 Android 模拟器：

```bash
flutter emulators --launch Pixel_9_Pro
flutter run -d emulator-5554
```

运行到 Chrome：

```bash
flutter run -d chrome
```

更多调试命令见 [调试指南.md](./调试指南.md)。

## Development

常用检查：

```bash
flutter analyze
flutter test
```

调试快捷键：

- `r`: hot reload
- `R`: hot restart
- `q`: quit

## Status

当前项目已完成 Flutter 工程初始化，后续将基于 `.claude/` 中的 PRD 和高保真 HTML 原型继续实现 App 页面与交互。

## License

Private project.
