# 虚拟手柄重做：单摇杆 + 业务按钮

- **Date**: 2026-05-26
- **Feature**: `lib/features/controller/`
- **Status**: Approved (ready for implementation plan)

## 背景

当前 `ControllerScreen` 是手写的十字 D-pad + ABXY 四键，不够成熟。决定删掉重做，改用：

- **摇杆**：`flutter_joystick`（`base` / `stick` 接收任意 widget，把它当成"边界数学 + 手势分发"用，UI 完全自绘）。
- **按钮**：自己写。游戏 ABXY 与机器人控制的语义不匹配，没必要套通用库。

## 决策快照

| 维度 | 决策 | 备注 |
|---|---|---|
| 摇杆数量 | 单摇杆 + 按钮 | 左下摇杆，右下按钮区 |
| 摇杆 → proto | 离散桶 | 不动 proto，连续值就近落到 `MOVE_FORWARD/BACKWARD/TURN_LEFT/RIGHT/STOP` |
| 按钮语义 | 业务按钮 | 急停 + 喇叭 + 灯光 + 拍照（共 4 个，急停单独突出） |
| 急停发什么 | `CommandType.STOP` | 不走 `CUSTOM_ACTION`，与摇杆松手共用同一条停车通路 |
| 其他按钮发什么 | `CUSTOM_ACTION` + `[index]` | 索引从 0 开始：horn=0, light=1, photo=2 |
| UI 风格 | 沿用现有深色"塑料件"风 | 与 `_BackdropGrid`、原 D-pad 的 `CustomPaint` 渐变高光一致 |
| 横竖屏 | 保留切换按钮 | `ControllerLayout.landscape / portrait` 不变 |

## 总体布局

横屏（默认）：
- 顶部：状态条（连接灯 + 当前动作文字），沿用现有 `_StatusBar`
- 左下：摇杆，220–260dp 圆盘
- 右下：4 个业务按钮，急停单独突出

竖屏：摇杆左下，按钮右下，间距收紧。

返回按钮 + 横竖屏切换按钮维持原位（左上 / 右上）。

## 组件

### `widgets/joystick_pad.dart`

包一层 `flutter_joystick` 的 `Joystick`：

- `base` 槽：自绘圆盘 widget（`CustomPaint`），径向渐变 + 内圈高亮，与原 D-pad 同色调
- `stick` 槽：自绘摇杆头 widget（`CustomPaint`），凸起塑料感 + 顶部高光
- 监听 `Joystick.listener(StickDragDetails details)`：把 `(x, y)` 转成桶 → 调 vm 的 `onStickMove(MoveDirection?)`
- `onStickReleased`：调 vm 的 `onStickRelease()`
- 视觉补充：底盘四个方向各有一个低亮三角箭头，被推向的那个亮起，提示"实际是四方向"

桶逻辑：
```
r = sqrt(x*x + y*y)
if (r < 0.25) -> MoveDirection? = null（死区）
else if (|x| > |y|) -> x > 0 ? right : left
else                -> y > 0 ? down : up   // joystick 库 y 轴向下为正
```

### `widgets/joystick_icon.dart`

静态、不可交互的小图标版本，用于首页 tile（替换现有 `DPadIcon`）。直接复用 `joystick_pad.dart` 里的 `_JoystickBasePainter` + `_JoystickStickPainter`，居中绘制即可。

### `widgets/action_button.dart`

单个业务按钮：
- `CustomPaint` 画圆形/圆角矩形塑料盖，带按下缩放（`AnimatedScale` 0.92）
- 接收 `IconData icon`、`String label`、`Color color`、`bool pressed`、`VoidCallback onPressed`
- 急停按钮使用同一个 widget，仅传更大的 `size` 和红色配色

### `widgets/action_button_cluster.dart`

4 个按钮 + 急停的布局容器：
- 急停在中央顶部、明显大一号（约 1.4 倍）
- 其余 3 个（喇叭 / 灯光 / 拍照）水平/网格排在急停下方
- 整体外圈也有一个低亮"碟"作底（与摇杆呼应），用 `CustomPaint`

按钮列表（默认）：

| key | 标签（en/zh） | 图标 | 颜色 | 发送 |
|---|---|---|---|---|
| `eStop` | E-Stop / 急停 | `Icons.stop_circle` | 红 `0xFFE8443B` | `CommandType.STOP` |
| `horn` | Horn / 喇叭 | `Icons.volume_up` | 蓝灰 `0xFF6E7A8A` | `CUSTOM_ACTION` + `[0]` |
| `light` | Light / 灯光 | `Icons.flashlight_on` | 琥珀 `0xFFEFC72E` | `CUSTOM_ACTION` + `[1]` |
| `photo` | Photo / 拍照 | `Icons.photo_camera` | 青绿 `0xFF3CCB4E` | `CUSTOM_ACTION` + `[2]` |

## ViewModel 改动

`features/controller/ui/controller_view_model.dart`：

- 删除：`enum DPadDirection`、`enum FaceButton`、`pressDir`、`releaseDir`、`tapFace`、`_dirToCommand`
- 新增：
  - `enum MoveDirection { up, down, left, right }`（仅 UI/桶状态用，**不发到 proto**）
  - `enum ActionButton { eStop, horn, light, photo }`
  - `MoveDirection? activeDir`（已被推向的桶）
  - `ActionButton? flashing`（按下后短暂高亮的按钮）
  - `void onStickMove(MoveDirection? bucket)`：与 `activeDir` 不同才更新 + 发命令；`bucket==null` 且原先非 null → 发 `STOP`
  - `void onStickRelease()`：清 `activeDir`，发 `STOP`
  - `void tapAction(ActionButton b)`：急停 → `STOP`；其他 → `CUSTOM_ACTION + [index]`，180ms 后清 `flashing`

`MoveDirection → CommandType` 映射：

```
up    -> MOVE_FORWARD
down  -> MOVE_BACKWARD
left  -> TURN_LEFT
right -> TURN_RIGHT
```

`ActionButton.index` 与 `CUSTOM_ACTION` 参数：horn=0, light=1, photo=2（急停不走这条路）。

## Screen 改动

`features/controller/ui/controller_screen.dart`：

- import 把 `d_pad.dart` / `face_buttons.dart` 换成新四个 widget
- `_LandscapeLayout` / `_PortraitLayout` 内的 `DPad` → `JoystickPad`，`FaceButtonCluster` → `ActionButtonCluster`
- 状态条文字仍然用 `vm.activeDir` 选择 `dirUp/Down/Left/Right`，逻辑不变（只是枚举换了名字）

## Home tile

`features/home/ui/home_screen.dart` 把 `DPadIcon(size: 120)` 替换为 `JoystickIcon(size: 120)`。

## 文件清单

### 新增
- `lib/features/controller/ui/widgets/joystick_pad.dart`
- `lib/features/controller/ui/widgets/joystick_icon.dart`
- `lib/features/controller/ui/widgets/action_button.dart`
- `lib/features/controller/ui/widgets/action_button_cluster.dart`

### 删除
- `lib/features/controller/ui/widgets/d_pad.dart`
- `lib/features/controller/ui/widgets/face_buttons.dart`

### 修改
- `lib/features/controller/ui/controller_view_model.dart`
- `lib/features/controller/ui/controller_screen.dart`
- `lib/features/home/ui/home_screen.dart`
- `pubspec.yaml`（加 `flutter_joystick: ^0.2.2`）
- `lib/l10n/app_en.arb` / `app_zh.arb`（按钮文案 + 4 个 action 标签；保留现有 `dirUp/Down/Left/Right`、`controllerStatusIdle/Offline` 等）

## 国际化

新增 ARB 键：

```
"actionEStop":  "E-Stop"        / "急停"
"actionHorn":   "Horn"          / "喇叭"
"actionLight":  "Light"         / "灯光"
"actionPhoto":  "Photo"         / "拍照"
```

`OnboardingStep` 这种"模型层不能依赖 BuildContext"的模式不适用于按钮（按钮在 widget 树里），直接 `context.l10n.actionXxx` 即可。

## 测试（`test/widget_test.dart` 追加）

ViewModel 单测（不需要 widget 树即可验证业务）：

- 推右 → vm 收到的 fake repo 记录到 `TURN_RIGHT`
- 推右后 → 推上 → 顺序记录 `TURN_RIGHT`、`MOVE_FORWARD`
- 同向连续推 → 不重复发命令（桶未变）
- 死区内 (`r < 0.25`) → 不发命令
- 推过之后回到死区 → 发 `STOP`
- `onStickRelease` → 发 `STOP`
- 点急停 → 发 `STOP`（不是 `CUSTOM_ACTION`）
- 点 horn / light / photo → `CUSTOM_ACTION` 且 `parameters[0]` == 0 / 1 / 2
- `repository == null` 模拟模式：所有调用都不抛异常，UI 状态仍然变化

Widget 烟雾测试：
- `ControllerScreen` 在 `landscape` / `portrait` 都能渲染、找到 `JoystickPad` 和 `ActionButtonCluster`
- 横竖屏切换后 vm 实例不重建（`ChangeNotifierProvider` 顶在 `ControllerScreen`，与现有结构一致）

## 错误处理

- gRPC 错误已经被 `RobotRepository.safeCall` 包成 `RpcResult`；vm 调用 `_repository?.sendCommand(...)` 时**忽略返回值**（fire-and-forget），与现有 `pressDir` / `tapFace` 行为一致
- `repository == null` → 所有发送语句都被 `?.` 短路，UI 仍然响应

## 非目标 (Out of scope)

- 不改 `proto/robot.proto`、不跑 `make proto`
- 不引入连续速度命令（未来如果固件支持，新加 `MOVE_VECTOR` 是另一个 spec）
- 不做按钮自定义/拖拽布局（v2 可能考虑 `virtual_gamepad_pro`）
- 不接真实手柄（蓝牙 / USB gamepad）
- 不做触觉反馈 / 声音反馈

## Open questions

无。设计经用户逐段确认。
