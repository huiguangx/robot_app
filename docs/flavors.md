# Flavors（多维度构建）

本项目支持 **device × env** 两个维度，组合出 6 个 flavor。所有变体共用同一份 Dart 代码，只在 UI 层按 device 分发；APK 之间靠 `applicationId` 互不冲突，**6 个变体能并存在同一台手机/平板上**。

## 维度一：device（设备形态）

| device | 入口前缀 | applicationId 段 | 含义 |
|--------|----------|-----------------|------|
| `phone` | `main_phone_*.dart` | （无） | 手机版 UI（默认） |
| `pad`   | `main_pad_*.dart`   | `.pad` | 平板版 UI |

## 维度二：env（环境）

| env | applicationId 段 | 角标 | 日志 | 崩溃上报 |
|-----|------------------|------|------|---------|
| `dev`     | `.dev`     | DEV  | debug+ | 关 |
| `staging` | `.staging` | BETA | debug+ | 开 |
| `prod`    | （无）     | 无   | warn+  | 开 |

## 6 个组合

| flavor | 入口文件 | Android applicationId | 桌面名 |
|--------|----------|----------------------|--------|
| `phoneDev`     | `lib/main_phone_dev.dart`     | `com.magiclab.robot.dev`         | MagicLab DEV    |
| `phoneStaging` | `lib/main_phone_staging.dart` | `com.magiclab.robot.staging`     | MagicLab Beta   |
| `phoneProd`    | `lib/main_phone_prod.dart`    | `com.magiclab.robot`             | MagicLab        |
| `padDev`       | `lib/main_pad_dev.dart`       | `com.magiclab.robot.pad.dev`     | MagicLab Pad DEV   |
| `padStaging`   | `lib/main_pad_staging.dart`   | `com.magiclab.robot.pad.staging` | MagicLab Pad Beta  |
| `padProd`      | `lib/main_pad_prod.dart`      | `com.magiclab.robot.pad`         | MagicLab Pad       |

> 后端始终是机器人裸 IP，经 `EndpointResolver` 解析，**不随 flavor 变化**。

## 运行 / 构建命令

加了 flavor 后，**必须带 `--flavor` 和 `-t` 入口**，不能再裸跑 `flutter run`。

### IDE（推荐）

VSCode / Cursor 按 F5，从 6 条 launch 配置里挑一条（`.vscode/launch.json` 已配）。
Android Studio / IDEA 在 Run Configurations 里照样建 6 条。

### Make（命令行）

```bash
# 手机版（向后兼容：make dev = make phone-dev）
make phone-dev / phone-staging / phone-prod
make build-phone-dev / build-phone-staging / build-phone-prod

# 平板版
make pad-dev / pad-staging / pad-prod
make build-pad-dev / build-pad-staging / build-pad-prod

# 多设备时指定 device-id
make pad-dev DEVICE=emulator-5554
```

### 原始命令

```bash
flutter run --flavor phoneDev -t lib/main_phone_dev.dart [-d <device>]
flutter run --flavor padDev   -t lib/main_pad_dev.dart   [-d <device>]

flutter build apk --release --flavor padProd -t lib/main_pad_prod.dart
```

(`flutter test` 不打包，不受影响；裸 `flutter run` 仍可用，`main.dart` 默认走 `phoneDev`。)

## 配置落在哪

- **Dart 层** `lib/config/app_environment.dart` —— `Flavor` + `DeviceTarget` 枚举，`AppConfig` 携带两者，6 个 const 实例 (`phoneDev`/`phoneStaging`/`phoneProd`/`padDev`/`padStaging`/`padProd`)。`AppConfig.dev/staging/prod` 保留为旧 alias，指向对应 phone 版。
- **入口** `lib/main_<device>_<env>.dart` —— 各自 `bootstrap(AppConfig.<device><Env>)`。
- **统一启动** `lib/bootstrap.dart` —— 装崩溃钩子、按 config 设日志级别、起 DI。
- **角标** `lib/app.dart` 的 `_FlavorBanner` —— 非 prod 显示 DEV/BETA 角标。
- **Android** `android/app/build.gradle.kts` —— 两个 `flavorDimensions` (`device`, `env`)，6 种组合自动生成。`manifestPlaceholders` 拼出 `${appName}${envLabel}`，由 manifest 的 `android:label="${appName}${envLabel}"` 消费。

## iOS 配置（需在 Mac 上用 Xcode 手动完成）

Android 已配好。**iOS 没有原生 flavor 概念**，需用 Xcode 的 build configuration + scheme 模拟。以下步骤在 Mac 上 `open ios/Runner.xcworkspace` 后操作：

### 1. 建 build configurations

Project → Runner → Info → Configurations。当前有 Debug/Release/Profile。
为每个 flavor 各复制一套，命名：
`Debug-phoneDev / Release-phoneDev / Profile-phoneDev`、`...-phoneStaging`、`...-phoneProd`、`...-padDev`、`...-padStaging`、`...-padProd`（共 18 个）。

> 工作量大，可以分阶段：先只配 `phoneDev` 和 `padDev` 跑通，正式发版前再补齐其余。

### 2. 每个 configuration 设 bundle id

Target Runner → Build Settings → Packaging → `Product Bundle Identifier`，按 configuration 分别填：

| configuration 后缀 | Bundle Identifier |
|--------------------|-------------------|
| `-phoneDev`     | `com.magiclab.robot.dev`         |
| `-phoneStaging` | `com.magiclab.robot.staging`     |
| `-phoneProd`    | `com.magiclab.robot`             |
| `-padDev`       | `com.magiclab.robot.pad.dev`     |
| `-padStaging`   | `com.magiclab.robot.pad.staging` |
| `-padProd`      | `com.magiclab.robot.pad`         |

顺手把当前占位的 `com.example.myApp`（见 `project.pbxproj`）一并清掉。

### 3. 建 schemes

Product → Scheme → Manage Schemes → `+`，建 6 个 scheme（`phoneDev` / `phoneStaging` / `phoneProd` / `padDev` / `padStaging` / `padProd`），各自 Run/Archive 等绑定到对应 configuration。

### 4. 应用名（桌面名）

Info.plist 里把 `CFBundleDisplayName` 设为 `$(APP_DISPLAY_NAME)`，并在每个 configuration 的 Build Settings 加 User-Defined `APP_DISPLAY_NAME`，对照上表「桌面名」一栏填。

### 5. 验证

```bash
flutter run --flavor padDev -t lib/main_pad_dev.dart
```

> 详细带图步骤可参考 Flutter 官方 [Creating flavors of a Flutter app](https://docs.flutter.dev/deployment/flavors)。

## 待办

- [ ] iOS：按上面 5 步在 Xcode 配 6 套 configuration / scheme / bundle id（需 Mac）
- [ ] 各 flavor 的 launcher 图标区分（dev/staging 加角标图标，pad 版可换圆角更大的版本），可用 `flutter_launcher_icons` 按 flavor 生成
- [ ] release 签名：`build.gradle.kts` 里 prod 仍用 debug 签名，上线前换正式 keystore
- [ ] iPad 版 UI（阶段 2 起开始按 feature 分目录铺开）
