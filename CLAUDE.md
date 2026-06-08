# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Conventions

- **Git commit messages: 用中文写** — 团队成员都是中文母语者，提交历史用中文更便于审阅。代码注释、变量名、文档保持英文。

## Commands

- `flutter pub get` — fetch dependencies
- `flutter run` — run on the default device (add `-d <device>` to pick one). Bare run defaults to the **dev** flavor via `lib/main.dart`.
- **Flavors**: 两个维度 device (`phone`/`pad`) × env (`dev`/`staging`/`prod`)，组合出 6 个 flavor — see `docs/flavors.md`. To run/build a specific one you MUST pass both `--flavor` and the entrypoint, e.g. `flutter run --flavor phoneDev -t lib/main_phone_dev.dart` 或 `flutter build apk --release --flavor padProd -t lib/main_pad_prod.dart`. Android applicationIds: `com.magiclab.robot[.pad][.dev|.staging]`. 老的 `make dev/staging/prod` 仍可用，自动 fallback 到 phone 版。
- `flutter analyze` — static analysis (uses `flutter_lints` via `analysis_options.yaml`)
- `flutter test` — run the full test suite
- `flutter test test/widget_test.dart --plain-name "<name>"` — run a single test
- `make proto` — regenerate Dart gRPC code from `proto/*.proto` into `lib/generated/`. Requires `protoc` and the `protoc-gen-dart` plugin at `$HOME/.pub-cache/bin/protoc-gen-dart` (`dart pub global activate protoc_plugin`).
- `make clean` — wipe `lib/generated/`
- l10n is generated automatically by Flutter on build/run because `pubspec.yaml` has `generate: true`. Config lives in `l10n.yaml`; ARB sources in `lib/l10n/app_*.arb`.

## Architecture

**Feature-based MVVM with Provider.** All UI code lives in `lib/features/<feature>/ui/` as a pair: `<feature>_screen.dart` (View, usually a `StatelessWidget` that wraps its body in a `ChangeNotifierProvider` for the local VM) and `<feature>_view_model.dart` (extends `BaseViewModel`). Views read state with `context.watch<VM>()`.

**`BaseViewModel`** (`lib/shared/utils/base_view_model.dart`) is a `ChangeNotifier` with shared `isLoading` / `error` state via protected `setLoading` / `setError`. Feature VMs add their own state on top.

**Routing** is `go_router` configured statically in `lib/config/routing.dart` (`AppRouter.config`). `initialLocation` is `/login`. Routes are flat: `/login`, `/onboarding`, `/bluetooth`, `/wifi-setup`, `/`. Navigation uses `context.go(...)`.

**Dependency injection** happens once in `lib/main.dart` via `MultiProvider`:
- `LocaleController` (ChangeNotifier) — app-wide `Locale` override read by `MyApp` to drive `MaterialApp.router.locale`.
- `GrpcService` — long-lived, lazy `ClientChannel` to `localhost:50051` (insecure). Inject this, not channels directly.
- `EameApp` — facade aggregating the per-domain repos (`system`, `motion`, `map`, `guide`, `faceVip`, `media`, `traj`); this is what feature VMs depend on for unary/on-demand RPCs.
- `RobotStateStore` (ChangeNotifier) — single owner of the long-lived `subscribeRobotState` server stream; widgets `watch` it instead of opening their own streams.

**gRPC layer.** Proto schema is `proto/eame_app.proto` (`EameApp` service). Generated code in `lib/generated/` is committed and regenerated via `make proto`. Per-domain repos extend `EameRepoBase` (`lib/data/repositories/eame/`), which mixes in `RpcErrorHandler.safeCall` (`lib/data/services/rpc_result.dart`) — converting unary RPCs into a sealed `RpcResult<T>` (`RpcSuccess` / `RpcFailure`) — and adds `unwrap` to fold an embedded business `Result` (code ≠ 0) into an `RpcFailure`. Streaming RPCs are returned as raw `Stream<T>` and the consumer manages the subscription. `controller` and `wifi_setup` are currently pure-UI/simulated screens with no backend wiring (Wi-Fi is provisioned over BLE, not gRPC); the controller's robot control is a future task.

**Localization.** Two locales: `en`, `zh`. Access strings via `context.l10n` (extension in `lib/shared/utils/l10n_extension.dart`) which returns `AppLocalizations`. When a model needs to expose localized text without depending on `BuildContext` (e.g. `OnboardingStep`), store `String Function(AppLocalizations)` callbacks instead of raw strings.

**`flutter_architecture_samples/`** is a vendored copy of an external reference repo (Brian Egan's Flutter architecture samples). It is **not** part of this app — do not edit it, run its tests, or treat its patterns as authoritative for this project.
