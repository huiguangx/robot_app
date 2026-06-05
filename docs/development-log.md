# 开发日志 (Development Log)

> 按时间倒序记录每个有实质改动的提交：**做了什么 + 为什么 + 关键文件**，
> 用于日后溯源。视觉/UI 类改动另见 `docs/superpowers/specs/`，
> 线上事故复盘见 `docs/postmortems/`，连接/配网设计见 `docs/design/`。
>
> 约定：每条标题挂 commit 短 SHA；未提交的进行中工作标注 `(未提交)`。

---

## `066ca9a` 多环境第二批：flavor (dev / staging / prod)

**目标**：把单一构建拆成测试/体验营/正式三个环境，三个包能在同一台手机并存，
为上线和分发做准备。

**为什么**：原本只有一个包(占位包名 `com.example.my_app`)，无法在同一台手机
并存对比，也无法一眼区分测试包和正式包——存在把连着测试机的包当正式版发出去的
风险。三个环境的差异仅限**包名 / 角标 / 日志与上报开关**；后端始终是机器人裸 IP，
经 `EndpointResolver` 解析，不随 flavor 变化。

**正式包名**：`com.magiclab.robot`(测试 `.dev`、体验营 `.staging`)。

**做了什么**：
- `lib/config/app_environment.dart` —— `Flavor` 枚举 + `AppConfig`
  (appName / bannerLabel / verboseLogging / crashReportingEnabled)，dev/staging/prod
  三个 const 实例；全局 `appConfig`(未 bootstrap 时回退 dev，保证 widget 测试可直接 pump)。
- `lib/bootstrap.dart` —— 从原 `main.dart` 抽出的统一启动体，接收 `AppConfig`，
  按 config 设日志级别(`AppLog.setVerbose`)，崩溃钩子照旧(Sentry 就绪后按
  `crashReportingEnabled` 分流)。
- `lib/main_dev.dart` / `main_staging.dart` / `main_prod.dart` —— 三个入口各
  `bootstrap(AppConfig.x)`；`main.dart` 退化为默认 dev 入口(裸 run / 工具链用)。
- `lib/app.dart` `_FlavorBanner` —— 非 prod 显示 DEV/BETA 角标。
- `android/app/build.gradle.kts` —— 包名改 `com.magiclab.robot`，加
  `flavorDimensions("env")` + 三个 productFlavor(各 `applicationIdSuffix` +
  `manifestPlaceholders["appName"]`)；manifest `android:label="${appName}"`。
- MainActivity.kt 包名与目录从 `com/example/my_app` 迁到 `com/magiclab/robot`。
- 文档 `docs/flavors.md`(含 iOS 在 Xcode 手动配置的 5 步)，更新 CLAUDE.md 命令段。

**iOS 未做**：iOS 无原生 flavor，需在 Mac 用 Xcode 配 build configuration + scheme +
bundle id，步骤已写入 `docs/flavors.md`。当前 `com.example.myApp` 占位仍在
`project.pbxproj`。

**验证**：`flutter analyze` 无 issue；`flutter test` 19 passed(同一预存 login
渲染失败无关)；`flutter build apk --flavor dev` 与 `--flavor prod` 均成功，合并
manifest 确认 applicationId 分别为 `com.magiclab.robot.dev` 与 `com.magiclab.robot`
(证明可并存)。

---

## `d0c19c4` 可观测性第一批：结构化日志 + 崩溃上报预留接口

**目标**：为上线做准备，补齐"现场黑匣子"——日志记录过程、崩溃上报抓事故现场。
要求**零业务逻辑入侵**（VM / Repository / 页面逻辑不改，只加日志行或包全局钩子）。

**为什么**：原本全靠 2 处 `debugPrint`，且没有任何全局错误处理。App 在用户手机上
崩溃或 RPC 失败时，开发侧完全无感知。机器人控制类 App 的现场问题强依赖"当时的
连接状态 + 网络抖动"，本地难复现，日志往往是唯一破案线索。

**做了什么**：
- 新增 `logger` 依赖。
- `lib/shared/utils/app_logger.dart` —— 全局单例 `log`，封装 `logger` 包，按构建
  类型分级（release 只记 warning+），并把 info/warn/error 同时作为"面包屑"
  转发给崩溃上报。
- `lib/shared/crash/crash_reporter.dart` —— 抽象接口 `CrashReporter`
  (`captureException` / `addBreadcrumb`)，业务只依赖接口不依赖具体 SDK。
- `lib/shared/crash/log_only_crash_reporter.dart` —— 当前唯一实现，只把崩溃打到
  日志、不远程上报（Sentry 自托管尚未就绪）。
- `lib/main.dart` —— `runZonedGuarded` 包裹启动，挂 `FlutterError.onError`
  (UI 层) + `PlatformDispatcher.onError`(异步) + Zone 兜底，全部汇入
  `CrashReporter`；`debugPrint` 选址日志改为 `log.i`。
- 关键点加日志（不改逻辑）：`GrpcService.reconnect` 换 channel、
  `RobotStateStore._onDisconnect` 断线退避、`RpcErrorHandler.safeCall` 捕到
  `RpcFailure` 的 code/message、`blocks_screen` 的 Blockly 错误。

**接入 Sentry 的方式（未来）**：写一个 `SentryCrashReporter implements CrashReporter`，
在 `main.dart` 把 `const LogOnlyCrashReporter()` 换成它，一行改动，业务代码不动。

**验证**：`flutter analyze` 无 issue；`flutter test` 19 passed（1 个 login 渲染
测试为**预先存在**的布局溢出 + pumpAndSettle 超时失败，与本批无关）；
`flutter build apk --debug` 成功。

---

## `c0ac0ef` vm: BaseViewModel 防 use-after-dispose；删除空的 HomeViewModel

**为什么**：页面级 VM(bluetooth、wifi_setup 等)会在 2s await/timer 后调
`notifyListeners()`。若用户在完成前离开路由，Provider 已 dispose 该 VM，迟到的
回调抛 "used after being disposed"。此前只有 `LoginViewModel` 自己取消 timer 处理了，
其余 7 个 VM 都暴露在风险下。

**做了什么**：
- `BaseViewModel.notifyListeners()` 在 dispose 后变为 no-op，并暴露 `disposed`
  标志供子类在 await 后提前 bail。一处修复覆盖全部 7 个 feature VM。
- 删除 `HomeViewModel`：零引用的空桩(home_screen 直接读 EameApp)，留着会误导
  "home 有 VM"。
- 新增 `test/base_view_model_test.dart` 覆盖 dispose 守卫。

---

## `13af78d` eame: 移除遗留 robot.proto 体系，DI 瘦身到 EameApp

**为什么**：`robot.proto`/`RobotService` 是真正的 EameApp 后端落地之前的 demo 脚手架。
如今每个 feature 都走 EameApp，这套旧代码成了死重(-1242 行)。

**做了什么**：
- 删除 `proto/robot.proto` + 生成的 `robot.pb*.dart` + 失效的 `generated.dart`
  barrel + `RobotRepository`。
- 从 `GrpcService` 剥离 `robotClient`/`RobotServiceClient`；`main.dart` DI 去掉
  `RobotRepository`(现为 GrpcService + EameApp + RobotStateStore 三者)。
- `controller` 与 `wifi_setup` 降级为纯 UI/模拟页：wifi 走 BLE 配网而非 gRPC，
  controller 的机器人控制留作后续任务。
- home 状态点改为探测 EameApp 是否存在，而非 RobotRepository。
- 重写 `controller_view_model_test` 改为断言可视状态。
- 更新 CLAUDE.md 的 gRPC 层文档为 EameApp 架构。

> 注：此提交清理过程中本地曾出现一次编译不过的中间状态(残留引用)，最终以这一条
> 干净提交收口。

---

## `3102296` eame: EameApp repo 拆分为 门面 + 端点解析器 + 状态存储

**为什么**：单体 `EameAppRepository` 随着 schema 扩张难以维护；同时需要"启动选址 +
运行时换机 + 长流共享"的连接基建。

**做了什么**：
- 用 `EameApp` 门面替代单体 repo，聚合 7 个按域拆分的 repo
  (system/motion/map/guide/faceVip/media/traj)，共享同一 `GrpcService` 通道和
  `sender_ip`。
- 新增 `EndpointResolver`：启动时按优先级选 gRPC host
  (持久化 override → mDNS → `--dart-define=ROBOT_HOST` → localhost:50051)。
- 新增 `RobotStateStore`：单点订阅长生命周期共享流，通道替换时经
  `GrpcService.addOnChannelReplaced` 自动重订阅。
- 新增 debug-settings 页：运行时手动覆盖端点。
- 从扩展后的 schema 重新生成 eame_app proto 绑定。
- 配套设计文档 `docs/design/device-provisioning-and-connection.md`。

---

## `301a2e0` connectivity: 新增 EameApp gRPC 探活页做后端冒烟测试

**为什么**：需要一个最小入口验证 App 能否真正连上 :50051 的 EameApp 网关。

**做了什么**：
- 引入 EameApp 服务的最小 4 方法子集(heartbeat、getDeviceSN、getVersionNum、
  checkCommonConfigsUpdate)，proto 包名与签名严格对齐 `protocols/A2601` 以路由到
  真实服务。
- `EameAppRepository`(后被 3102296 的门面取代)基于 `GrpcService.eameAppClient`，
  复用 `RpcResult`。
- `ConnectivityViewModel` 逐项跑探活并记录每个调用的状态；页面展示每个 RPC 的
  成功/数据或 gRPC 错误码+消息。
- `main.dart` 支持 `--dart-define`(ROBOT_HOST/PORT)覆盖；home 加入口卡片
  → `/connectivity`。

