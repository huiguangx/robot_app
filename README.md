# my_app

MagicLab 双足机器人控制 App(Flutter,gRPC 直连机器人)。

> 架构、目录与提交沿革见 `docs/development-log.md`;
> 多环境构建详见 `docs/flavors.md`;
> 设计/复盘见 `docs/design/` 与 `docs/postmortems/`。

## 环境要求

- Flutter SDK(`flutter --version` 看一眼,Dart SDK ≥ 3.12)
- Android:JDK 17、Android SDK
- iOS:仅 Mac,Xcode
- 重新生成 gRPC 代码用 `make proto`,需要 `protoc` 和 dart 插件
  (`dart pub global activate protoc_plugin`,首次)

## 第一次拉代码

```bash
flutter pub get
```

## 三个环境怎么跑(重要)

项目有三个 flavor:**测试 / 体验营 / 正式**,包名各自独立,可在同一台手机并存。

| 环境 | flavor | Android applicationId | 角标 |
|------|--------|----------------------|------|
| 测试   | dev     | `com.magiclab.robot.dev`     | DEV  |
| 体验营 | staging | `com.magiclab.robot.staging` | BETA |
| 正式   | prod    | `com.magiclab.robot`         | 无   |

跑 App **必须指定 flavor 和入口**(否则 gradle 不知道 build 哪个),三种用法任挑一种:

### A. VSCode / Cursor —— 一键跑(推荐日常)

按 `F5` 或左侧 Run 面板,直接选下拉:
- **Run DEV (测试 · debug)** —— 日常开发用,带热重载和右上角 DEBUG 标
- **Run STAGING (体验营 · release)** —— 验收用,无 DEBUG 标
- **Run PROD (正式 · release)** —— 发布前对一遍,跟用户装的完全一致

> 为什么 staging/prod 直接用 release:三个 flavor 的差异仅在包名/角标/日志/上报开关,
> 调试在 dev 上完成已足够,staging/prod 主要验收最终成品。

配置文件 `.vscode/launch.json`,已提交,clone 即用。

### B. Android Studio / IntelliJ

`Run → Edit Configurations → +Flutter`,各建一条:
- Dart entrypoint: `lib/main_<flavor>.dart`
- Additional run args: `--flavor <flavor>`

(若用 IDEA,launch.json 默认不识别;手动建 3 条 Configuration 即可。)

### C. 命令行 / Make

```bash
make dev        # = flutter run --flavor dev -t lib/main_dev.dart
make staging
make prod

# 多台设备时指定:
make dev DEVICE=emulator-5554
make dev DEVICE=chrome           # 也能跑 web

# release 构建 APK:
make build-dev / build-staging / build-prod
```

不想用 make 的话,完整命令是:
```bash
flutter run --flavor dev -t lib/main_dev.dart [-d <device-id>]
```

`flutter devices` 看当前可用设备和 device-id;只接一台时 `-d` 可省。

## 常用命令速查

```bash
make analyze    # flutter analyze(静态检查)
make test       # flutter test(全部单测)
make proto      # 重新生成 lib/generated/*.dart
make clean      # 清掉生成的 proto Dart 代码
```

单测跑某一个:
```bash
flutter test test/controller_view_model_test.dart
flutter test --plain-name "stick into right bucket sends turnRight"
```

## 项目结构

完整说明见 `docs/development-log.md` 和 `CLAUDE.md`,这里是骨架:

```
lib/
  main.dart / main_dev.dart / main_staging.dart / main_prod.dart   # 入口
  bootstrap.dart                                                    # 统一启动
  app.dart                                                          # MaterialApp + 角标
  config/        app_environment.dart(flavor)、routing、theme
  data/          services / repositories(EameApp 域门面)/ stores
  generated/     gRPC 生成代码(由 make proto 维护,已提交)
  features/      <feature>/ui/<feature>_{screen,view_model}.dart
  shared/        utils、widgets、locale、crash
proto/           gRPC schema 源
docs/            development-log / flavors / design / postmortems / specs
```

## iOS 待办

iOS 的 flavor 配置需在 Mac 上用 Xcode 手动完成,5 步操作详见
[`docs/flavors.md`](docs/flavors.md#ios-配置需在-mac-上用-xcode-手动完成)。
当前 iOS 包名仍是占位 `com.example.myApp`,Mac 上接手时一并改掉。
