# 控制器页横屏返回出现错位中间态

- 日期：2026-05-28
- 涉及模块：`lib/features/controller/ui/controller_screen.dart`
- 严重程度：体验问题（不影响功能，但视觉非常突兀）
- 关键 API：`SystemChrome.setPreferredOrientations`、`PopScope`、
  `WidgetsBindingObserver.didChangeMetrics`

## 一、现象

控制器页（`/controller`）支持横/竖两种布局。问题集中在**横屏状态下点返回**：

1. 屏幕**先**完成 `Navigator.pop` —— 上一页（home）这一帧已经在画。
2. 系统旋转动画**才**把屏幕从横向转回竖向，耗时约 200~400ms。
3. 用户看到的中间态：home 页被强行拉伸渲染在横向屏上 → 突然 snap 回竖向。
   非常"脏"，像是 UI 没刷新完。

切换横/竖按钮也有类似问题：之前用 `vm.layout` 标志位驱动 UI 重排，VM 状态一变
UI 立刻按新方向画，但物理旋转还没开始 → 出现"竖向 UI 渲染在横向屏"的错位帧。

## 二、根本原因

`SystemChrome.setPreferredOrientations` 是**异步**的，请求一发出去就立刻 return，
但操作系统真正完成旋转还要几百毫秒。如果在请求之后立即触发会导致重排的动作
（pop、`setState`、`Navigator.push`），就会撞上"逻辑状态已变 / 物理屏幕未变"
的窗口期。

具体到这个页面，原代码两个错误：

1. **切换按钮**：`vm.toggleLayout()` 同步 `notifyListeners()`，UI 当帧重排，
   但 `setPreferredOrientations` 才刚请求 → 出现错位帧。
2. **返回按钮**：`Navigator.pop()` 直接走，`dispose` 里把方向锁回 portrait，
   但 pop 已经发生，home 那一帧画在了未旋转完的横向屏上。

## 三、修复

核心思路：**让 UI 跟随真实的 `MediaQuery.orientation`，并在返回时等屏幕真转完
再 pop。**

### 1. 切换横竖：UI 跟物理方向走，不要跟 VM 状态走

把按钮逻辑改成只调 `SystemChrome.setPreferredOrientations`，**不再**同步改 VM。
布局选择用 `OrientationBuilder` 监听 `MediaQuery.orientation`，只有系统旋转完
才触发 rebuild —— 旋转动画期间画面保持不变，自然没有错位帧。

```dart
OrientationBuilder(
  builder: (context, orientation) =>
      orientation == Orientation.landscape
          ? const _LandscapeLayout()
          : const _PortraitLayout(),
)
```

顺手把不再使用的 `ControllerLayout` enum / `_layout` 字段 / `toggleLayout`
方法都删了。

### 2. 返回：先等屏幕转回竖向，再 pop

三个零件协作：

- `PopScope(canPop: _canPop)` 接管所有返回路径（按钮 / 系统返回键 / 手势）。
- `WidgetsBindingObserver.didChangeMetrics` 监听 `physicalSize` 变化，检测
  旋转**真正**结束（宽高互换 = 旋转完成）。
- `_exit()` 异步流程：隐藏控制器 UI → 锁竖向 → 等 metrics 翻转（兜底 700ms 超时）
  → `_canPop = true` → 等一帧让 `PopScope` rebuild → `Navigator.pop()`。

```dart
class _ControllerBodyState extends State<_ControllerBody>
    with WidgetsBindingObserver {
  bool _exiting = false;
  bool _canPop = false;
  Completer<void>? _portraitSettled;
  Size? _lastSize;

  @override
  void didChangeMetrics() {
    final size = WidgetsBinding.instance.platformDispatcher.views.first
        .physicalSize;
    if (_lastSize != null && size != _lastSize) {
      _portraitSettled?.complete();
      _portraitSettled = null;
    }
    _lastSize = size;
  }

  Future<void> _exit() async {
    if (_exiting) return;
    final isLandscape =
        MediaQuery.of(context).orientation == Orientation.landscape;
    setState(() => _exiting = true);   // 先把控制器内容隐藏，只剩纯背景

    if (isLandscape) {
      _lastSize = WidgetsBinding.instance.platformDispatcher.views.first
          .physicalSize;
      _portraitSettled = Completer<void>();
      SystemChrome.setPreferredOrientations(
          const [DeviceOrientation.portraitUp]);
      await Future.any([
        _portraitSettled!.future,
        Future<void>.delayed(const Duration(milliseconds: 700)),
      ]);
    }

    if (!mounted) return;
    setState(() => _canPop = true);
    await WidgetsBinding.instance.endOfFrame; // 让 PopScope 用新值 rebuild
    if (mounted) Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) => PopScope(
        canPop: _canPop,
        onPopInvokedWithResult: (didPop, _) {
          if (!didPop) _exit();
        },
        child: /* ... */,
      );
}
```

返回时用户看到的过渡：横屏控制器 → 纯色背景（`_exiting=true` 隐藏内容）→
屏幕转回竖向 → home 页。中间没有任何错位帧。

代价：返回时间多了 200~400ms。比起视觉上的脏帧，这点延迟可以接受。

## 四、踩过的坑（修复过程中的弯路）

### 错误一：`canPop: false` 把自己的 pop 也拦了

第一版写成 `canPop: false`，想着"全部返回都先走 `_exit()`"。结果 `_exit()`
末尾自己调的 `Navigator.maybePop()` 也被 `PopScope` 拦回来触发
`onPopInvokedWithResult`，因为 `_exiting=true` 早 return，**永远 pop 不出去**，
卡在纯背景页。

**正确做法**：用状态切换 `_canPop` —— 初始 `false` 拦下用户操作，旋转完后
切到 `true` 再发起真正的 pop。

### 错误二：`setState` 后立即 pop，新的 `canPop` 还没 rebuild 进 PopScope

`setState(() => _canPop = true)` 不是同步生效的 —— 它只是把当前 frame 标记为 dirty，
真正的 rebuild 要等下一帧。如果立刻 `Navigator.pop()`,`PopScope` 还是用旧的
`canPop=false` 在拦，pop 又被拦回来。

**正确做法**：`await WidgetsBinding.instance.endOfFrame` 等一帧，让 `PopScope`
拿到新值再 pop。

## 五、复盘要点

通用原则：

1. **`SystemChrome.setPreferredOrientations` 是异步的**。任何依赖"屏幕方向已经
   变完"的后续动作，都不能紧跟在它后面同步执行。
2. **UI 逻辑跟随物理方向（`MediaQuery.orientation`），不要跟随 VM 中的逻辑标志位**。
   逻辑标志位只能驱动"请求改方向"这个动作，不能驱动 UI 重排。
3. **`PopScope.canPop` 是状态机，不是一次性钩子**。需要"先拦住、做完前置工作、
   再放行"时，必须切换 `canPop` 而不是在回调里手动 `Navigator.pop()`。
4. **`setState` → `Navigator.pop` 中间记得 `await endOfFrame`**。当 pop 行为依赖
   刚 setState 的新状态时，必须等一帧 rebuild 完。
5. **判断"旋转真正结束"用 `didChangeMetrics` + `physicalSize` 翻转检测**，比拍
   脑袋的 `Future.delayed` 可靠；同时加超时兜底应对桌面/web 这种不会触发尺寸
   变化的平台。

如果以后还有类似"做某个异步系统操作 → 然后导航"的场景（比如解除全屏、退出
沉浸模式、切语言重启等），都可以套这个模式。
