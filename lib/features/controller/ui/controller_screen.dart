import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';

import '../../../shared/utils/l10n_extension.dart';
import 'controller_view_model.dart';
import 'widgets/capture_tab_bar.dart';
import 'widgets/control_mode_toggle.dart';
import 'widgets/direction_pad.dart';
import 'widgets/intercom_bar.dart';
import 'widgets/joystick_pad.dart';
import 'widgets/side_tool_stack.dart';
import 'widgets/status_readout.dart';

class ControllerScreen extends StatelessWidget {
  const ControllerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => ControllerViewModel(),
      child: const _ControllerBody(),
    );
  }
}

class _ControllerBody extends StatefulWidget {
  const _ControllerBody();

  @override
  State<_ControllerBody> createState() => _ControllerBodyState();
}

class _ControllerBodyState extends State<_ControllerBody>
    with WidgetsBindingObserver {
  bool _exiting = false;
  bool _canPop = false;
  Completer<void>? _portraitSettled;
  Size? _lastSize;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    // Figma 是 844×390 横屏 — 进入页面默认锁横屏。
    SystemChrome.setPreferredOrientations(const [
      DeviceOrientation.landscapeLeft,
      DeviceOrientation.landscapeRight,
    ]);
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky);
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    SystemChrome.setPreferredOrientations(const [DeviceOrientation.portraitUp]);
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
    super.dispose();
  }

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
    setState(() => _exiting = true);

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
    await WidgetsBinding.instance.endOfFrame;
    if (mounted) Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: _canPop,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) _exit();
      },
      child: Scaffold(
        backgroundColor: const Color(0xFF0E1014),
        extendBody: true,
        extendBodyBehindAppBar: true,
        body: Stack(
          children: [
            // 视频占位 — 由用户要求保留不动。接 WebRTC 后换成 RTCVideoView。
            const Positioned.fill(child: _MockVideoFeed()),
            // 渐变蒙版 — 让顶部 / 底部的 UI 元素更易读，模仿 Figma 上下两条
            // 暗化条带（Rectangle 617 + Subtract）。
            const Positioned.fill(child: IgnorePointer(child: _EdgeShade())),
            if (!_exiting)
              Positioned.fill(
                child: OrientationBuilder(
                  builder: (context, orientation) =>
                      orientation == Orientation.landscape
                          ? _LandscapeLayout(onExit: _exit)
                          : _PortraitLayout(onExit: _exit),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

/// 上下两条暗化渐变 — 让 UI 控件叠在视频上更可读。
class _EdgeShade extends StatelessWidget {
  const _EdgeShade();

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          stops: const [0.0, 0.18, 0.82, 1.0],
          colors: [
            Colors.black.withValues(alpha: 0.55),
            Colors.transparent,
            Colors.transparent,
            Colors.black.withValues(alpha: 0.55),
          ],
        ),
      ),
    );
  }
}

/// 横屏布局 — Figma 设计稿是 844×390。
///
/// 用 baseline 坐标按 Figma 数值摆元素，再用 LayoutBuilder 整体缩放，
/// 这样不同 pad 尺寸都能保持原版构图。
class _LandscapeLayout extends StatelessWidget {
  const _LandscapeLayout({required this.onExit});

  final VoidCallback onExit;

  static const double _designW = 844;
  static const double _designH = 390;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final vm = context.watch<ControllerViewModel>();
    final padding = MediaQuery.paddingOf(context);

    return LayoutBuilder(builder: (context, c) {
      // 取 cover 缩放因子的较小值 — 保证设计稿不被裁，左右多出来的部分留作
      // safe-area 边距。
      final scale =
          math.min(c.maxWidth / _designW, c.maxHeight / _designH);

      // 实际显示尺寸。
      final w = _designW * scale;
      final h = _designH * scale;
      // 居中再考虑横屏 cutout。
      final dx = (c.maxWidth - w) / 2;
      final dy = (c.maxHeight - h) / 2;
      // 防止控件压到刘海 — 至少留 padding.left/right 的 margin。
      final safeLeft = math.max(dx, padding.left.toDouble());
      final safeRight = math.max(dx, padding.right.toDouble());

      return Stack(
        children: [
          Positioned(
            left: safeLeft,
            right: safeRight,
            top: dy,
            height: h,
            child: FittedBox(
              fit: BoxFit.contain,
              alignment: Alignment.center,
              child: SizedBox(
                width: _designW,
                height: _designH,
                child: _DesignCanvas(
                  vm: vm,
                  onExit: onExit,
                  l10n: l10n,
                ),
              ),
            ),
          ),
        ],
      );
    });
  }
}

/// 把 Figma 上每一个元素按坐标摆到 844×390 画布。
class _DesignCanvas extends StatelessWidget {
  const _DesignCanvas({
    required this.vm,
    required this.onExit,
    required this.l10n,
  });

  final ControllerViewModel vm;
  final VoidCallback onExit;
  // 用 dynamic 避免在文件顶部硬引 AppLocalizations 类型；
  // 调用都用 .controllerXxx 字符串属性。
  final dynamic l10n;

  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        // 返回按钮 (左上)。Figma id=78:996，位置 (60,12)→pad内坐标。
        Positioned(
          left: 16,
          top: 12,
          child: BackChip(
            onTap: onExit,
            tooltip: l10n.controllerTitle,
          ),
        ),
        // 顶部 capture tab。Figma id=78:1158/1161/1164，从 x=120 起。
        Positioned(
          left: 76,
          top: 12,
          child: CaptureTabBar(
            current: vm.captureTab,
            onSelect: vm.selectTab,
            labels: {
              CaptureTab.video: l10n.controllerTabVideo,
              CaptureTab.audio: l10n.controllerTabAudio,
              CaptureTab.intercom: l10n.controllerTabIntercom,
            },
          ),
        ),
        // 顶部中央 mode toggle。Figma id=78:1171，位置 x≈348,y=14。
        Positioned(
          left: 348,
          top: 14,
          child: ControlModeToggle(
            current: vm.mode,
            onSelect: vm.selectMode,
            remoteLabel: l10n.controllerModeRemote,
            guardLabel: l10n.controllerModeGuard,
          ),
        ),
        // 顶部右侧状态行。Figma id=78:1167，位置 x=547,y=25。
        Positioned(
          left: 547,
          top: 25,
          child: StatusReadout(
            latency: l10n.controllerLatency(vm.latencyMs),
            network: l10n.controllerNetwork,
            battery: l10n.controllerBattery,
          ),
        ),
        // 左侧工具列。Figma 起点 x=84,y=85（缩略图最高点）。
        Positioned(
          left: 84,
          top: 85,
          child: SideToolStack(
            cameraOn: vm.cameraOn,
            micOn: vm.micOn,
            onToggleCamera: vm.toggleCamera,
            onToggleMic: vm.toggleMic,
            cameraTooltip: l10n.controllerCamera,
            micTooltip: l10n.controllerMicrophone,
            thumbnailTooltip: l10n.controllerThumbnail,
          ),
        ),
        // 左下摇杆。Figma controller_Left frame 居中点 ≈(136,283)，
        // 实际渲染尺寸 136。
        Positioned(
          left: 68,
          top: 217.5,
          child: JoystickPad(
            size: 136,
            activeDir: vm.activeDir,
            onMove: vm.onStickMove,
            onRelease: vm.onStickRelease,
          ),
        ),
        // 右下方向键。Figma dish 起点 (640, 217.5)。DirectionPad 容器会
        // 在 dish 左 / 上方再扩出 105×100 的空间放 aux 圆，所以 Positioned
        // 的起点要往上 / 往左移这段距离。
        Positioned(
          left: 640 - 105,
          top: 217.5 - 100,
          child: DirectionPad(
            size: 136,
            activeDir: vm.dpadDir,
            onDown: vm.onDpadDown,
            onUp: vm.onDpadUp,
          ),
        ),
        // 底部对讲条。Figma id=78:1188，位置 x=292,y=297。
        Positioned(
          left: 292,
          top: 297,
          child: IntercomBar(
            ttsHint: l10n.controllerTtsHint,
            holdToTalkLabel: l10n.controllerHoldToTalk,
            emojiTooltip: l10n.controllerEmoji,
          ),
        ),
      ],
    );
  }
}

/// 视频流占位 — 模拟 WebRTC 视频帧不停更新。用滚动的渐变色带 + 网格线
/// 模拟"画面在动"，方便目视确认手柄半透明叠加生效。后端接入 WebRTC 后
/// 改用 RTCVideoView 替换它。
class _MockVideoFeed extends StatefulWidget {
  const _MockVideoFeed();

  @override
  State<_MockVideoFeed> createState() => _MockVideoFeedState();
}

class _MockVideoFeedState extends State<_MockVideoFeed>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 6),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return RepaintBoundary(
      child: AnimatedBuilder(
        animation: _controller,
        builder: (context, _) => CustomPaint(
          painter: _MockVideoPainter(progress: _controller.value),
          size: Size.infinite,
        ),
      ),
    );
  }
}

class _MockVideoPainter extends CustomPainter {
  _MockVideoPainter({required this.progress});

  final double progress;

  static const _palette = [
    Color(0xFFE8443B),
    Color(0xFFEFC72E),
    Color(0xFF3CCB4E),
    Color(0xFF2D8BF0),
    Color(0xFF9B5DE5),
    Color(0xFFFF6FB5),
  ];

  @override
  void paint(Canvas canvas, Size size) {
    const stripeHeight = 120.0;
    final offset = (progress * stripeHeight) % stripeHeight;
    final stripes = (size.height / stripeHeight).ceil() + 2;
    final paint = Paint();
    for (var i = -1; i < stripes; i++) {
      final top = i * stripeHeight - offset;
      final colorA = _palette[i.abs() % _palette.length];
      final colorB = _palette[(i.abs() + 1) % _palette.length];
      paint.shader = LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [
          colorA.withValues(alpha: 0.55),
          colorB.withValues(alpha: 0.55),
        ],
      ).createShader(Rect.fromLTWH(0, top, size.width, stripeHeight));
      canvas.drawRect(
        Rect.fromLTWH(0, top, size.width, stripeHeight),
        paint,
      );
    }

    final gridPaint = Paint()
      ..color = Colors.white.withValues(alpha: 0.08)
      ..strokeWidth = 1;
    const gridStep = 80.0;
    for (var x = 0.0; x < size.width; x += gridStep) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), gridPaint);
    }
    for (var y = 0.0; y < size.height; y += gridStep) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), gridPaint);
    }

    final tp = TextPainter(
      text: TextSpan(
        children: [
          const TextSpan(
            text: 'MOCK VIDEO FEED\n',
            style: TextStyle(
              color: Colors.white,
              fontSize: 22,
              fontWeight: FontWeight.w800,
              letterSpacing: 2,
            ),
          ),
          TextSpan(
            text:
                'webrtc placeholder · t=${(progress * 6).toStringAsFixed(1)}s',
            style: TextStyle(
              color: Colors.white.withValues(alpha: 0.7),
              fontSize: 13,
              fontWeight: FontWeight.w500,
              letterSpacing: 1,
            ),
          ),
        ],
      ),
      textDirection: TextDirection.ltr,
      textAlign: TextAlign.center,
    )..layout(maxWidth: size.width);
    tp.paint(
      canvas,
      Offset(
        (size.width - tp.width) / 2,
        size.height / 2 - tp.height / 2,
      ),
    );
  }

  @override
  bool shouldRepaint(covariant _MockVideoPainter old) =>
      old.progress != progress;
}

/// 竖屏 fallback — 设计稿是横屏 pad，竖屏只摆最关键的摇杆 + D-pad
/// 在底部，让手机用户至少能玩。
class _PortraitLayout extends StatelessWidget {
  const _PortraitLayout({required this.onExit});

  final VoidCallback onExit;

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<ControllerViewModel>();
    final padding = MediaQuery.paddingOf(context);
    final l10n = context.l10n;

    return LayoutBuilder(builder: (context, c) {
      const baseEdge = 16.0;
      const baseBottom = 24.0;
      final horizontalInset = math.max(padding.left, padding.right);
      final edgeInset = baseEdge + horizontalInset;
      final bottomInset = baseBottom + padding.bottom;

      const maxPad = 160.0;
      final byWidth = c.maxWidth * 0.4;
      final byHeight = c.maxHeight * 0.32;
      final pad = math.min(maxPad, math.min(byWidth, byHeight));

      return Stack(
        children: [
          SafeArea(
            child: Align(
              alignment: Alignment.topLeft,
              child: Padding(
                padding: const EdgeInsets.all(8),
                child: BackChip(onTap: onExit, tooltip: l10n.controllerTitle),
              ),
            ),
          ),
          Positioned(
            left: edgeInset,
            bottom: bottomInset,
            child: JoystickPad(
              size: pad,
              activeDir: vm.activeDir,
              onMove: vm.onStickMove,
              onRelease: vm.onStickRelease,
            ),
          ),
          Positioned(
            right: edgeInset,
            bottom: bottomInset,
            child: DirectionPad(
              size: pad,
              activeDir: vm.dpadDir,
              onDown: vm.onDpadDown,
              onUp: vm.onDpadUp,
            ),
          ),
        ],
      );
    });
  }
}
