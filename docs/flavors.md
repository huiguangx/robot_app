# Flavors（多环境构建）

本项目有三个环境，靠 Flutter **flavor** 实现，三个包能在同一台手机上并存。

| 环境 | flavor | 入口文件 | Android applicationId | 角标 | 日志 | 崩溃上报 |
|------|--------|----------|----------------------|------|------|---------|
| 测试   | `dev`     | `lib/main_dev.dart`     | `com.magiclab.robot.dev`     | DEV  | debug+ | 关 |
| 体验营 | `staging` | `lib/main_staging.dart` | `com.magiclab.robot.staging` | BETA | debug+ | 开 |
| 正式   | `prod`    | `lib/main_prod.dart`    | `com.magiclab.robot`         | 无   | warn+  | 开 |

> 三者差异只有：**包名、角标、日志/上报开关**。后端始终是机器人的裸 IP，
> 经 `EndpointResolver` 解析，**不随 flavor 变化**。

## 运行 / 构建命令

加了 flavor 后,**必须带 `--flavor` 和 `-t` 入口**,不能再裸跑 `flutter run`。
项目封了三种用法,任挑一种:

### IDE(推荐)

VSCode / Cursor 按 F5 选 `Run DEV / STAGING / PROD`(`.vscode/launch.json` 已配)。
Android Studio / IDEA 在 Run Configurations 里手建 3 条,每条:
entrypoint `lib/main_<flavor>.dart`、Additional run args `--flavor <flavor>`。

### Make(命令行)

```bash
make dev / staging / prod                      # debug 跑
make dev DEVICE=emulator-5554                  # 多设备时指定 device-id
make build-dev / build-staging / build-prod    # release 构建 APK
```

### 原始命令

```bash
flutter run --flavor dev     -t lib/main_dev.dart     [-d <device>]
flutter run --flavor staging -t lib/main_staging.dart [-d <device>]
flutter run --flavor prod    -t lib/main_prod.dart    [-d <device>]

flutter build apk --release --flavor prod -t lib/main_prod.dart
```

(`flutter test` 不打包,不受影响;裸 `flutter run` 仍可用,`main.dart` 默认走 dev。)

## 配置落在哪

- **Dart 层** `lib/config/app_environment.dart` —— `Flavor` 枚举 + `AppConfig`
  (appName / bannerLabel / verboseLogging / crashReportingEnabled)，三个 const
  实例 dev/staging/prod。
- **入口** `lib/main_<flavor>.dart` —— 各自 `bootstrap(AppConfig.<flavor>)`。
- **统一启动** `lib/bootstrap.dart` —— 装崩溃钩子、按 config 设日志级别、起 DI。
- **角标** `lib/app.dart` 的 `_FlavorBanner` —— 非 prod 显示 DEV/BETA 角标。
- **Android** `android/app/build.gradle.kts` —— `productFlavors` + 各自
  `applicationIdSuffix` 和 `manifestPlaceholders["appName"]`；manifest 的
  `android:label="${appName}"` 消费它。

## iOS 配置（需在 Mac 上用 Xcode 手动完成）

Android 已配好。**iOS 没有原生 flavor 概念**，需用 Xcode 的 build
configuration + scheme 模拟。以下步骤在 Mac 上 `open ios/Runner.xcworkspace` 后操作：

### 1. 建 build configurations

Project → Runner → Info → Configurations。当前有 Debug/Release/Profile。
为每个 flavor 各复制一套，命名：
`Debug-dev / Release-dev / Profile-dev`、`...-staging`、`...-prod`（共 9 个）。

### 2. 每个 configuration 设 bundle id

Target Runner → Build Settings → Packaging → `Product Bundle Identifier`，
按 configuration 分别填：

| configuration 后缀 | Bundle Identifier |
|--------------------|-------------------|
| `-dev`     | `com.magiclab.robot.dev`     |
| `-staging` | `com.magiclab.robot.staging` |
| `-prod`    | `com.magiclab.robot`         |

顺手把当前占位的 `com.example.myApp`（见 `project.pbxproj`）一并清掉。

### 3. 建 schemes

Product → Scheme → Manage Schemes → `+`，建 `dev / staging / prod` 三个 scheme，
各自 Run/Archive 等绑定到对应的 `*-dev` / `*-staging` / `*-prod` configuration。

### 4. 应用名（角标外的桌面名）

Info.plist 里把 `CFBundleDisplayName` 设为 `$(APP_DISPLAY_NAME)`，
并在每个 configuration 的 Build Settings 加 User-Defined `APP_DISPLAY_NAME`：
dev=`MagicLab DEV`、staging=`MagicLab Beta`、prod=`MagicLab`。

### 5. 验证

```bash
flutter run --flavor dev -t lib/main_dev.dart   # Flutter 的 --flavor 会匹配同名 scheme
```

> 详细带图步骤可参考 Flutter 官方
> [Creating flavors of a Flutter app](https://docs.flutter.dev/deployment/flavors)。

## 待办

- [ ] iOS：按上面 5 步在 Xcode 配 configuration / scheme / bundle id（需 Mac）
- [ ] 各 flavor 的 launcher 图标区分（dev/staging 加角标图标），可用
      `flutter_launcher_icons` 按 flavor 生成
- [ ] release 签名：`build.gradle.kts` 里 prod 仍用 debug 签名，上线前换正式 keystore
