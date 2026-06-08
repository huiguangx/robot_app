import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';

import '../../../shared/utils/l10n_extension.dart';
import 'controller_view_model.dart';
import 'widgets/action_button_cluster.dart';
import 'widgets/joystick_pad.dart';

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
    SystemChrome.setPreferredOrientations(const [DeviceOrientation.portraitUp]);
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

  void _toggleOrientation(Orientation current) {
    SystemChrome.setPreferredOrientations(
      current == Orientation.portrait
          ? const [
              DeviceOrientation.landscapeLeft,
              DeviceOrientation.landscapeRight,
            ]
          : const [DeviceOrientation.portraitUp],
    );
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
    // Let PopScope rebuild with canPop=true before we actually pop.
    await WidgetsBinding.instance.endOfFrame;
    if (mounted) Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return PopScope(
      canPop: _canPop,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) _exit();
      },
      child: Scaffold(
        backgroundColor: const Color(0xFF0E1014),
        // Allow background + joystick to extend behind status / nav bars.
        extendBody: true,
        extendBodyBehindAppBar: true,
        body: Stack(
          children: [
            // Backdrop + test pattern fill the entire screen, including
            // any cutouts and system bar areas.
            const Positioned.fill(child: _BackdropGrid()),
            // TODO(webrtc): 替换为真实视频流。第一阶段用 _MockVideoFeed
            // 滚动渐变占位，验证手柄半透明叠加效果；接入 WebRTC 后改为
            // RTCVideoView(_remoteRenderer)。
            const Positioned.fill(child: _MockVideoFeed()),
            if (!_exiting)
              Positioned.fill(
                child: OrientationBuilder(
                  builder: (context, orientation) =>
                      orientation == Orientation.landscape
                          ? const _LandscapeLayout()
                          : const _PortraitLayout(),
                ),
              ),
            if (!_exiting)
              SafeArea(
                child: Align(
                  alignment: Alignment.topLeft,
                  child: Padding(
                    padding: const EdgeInsets.all(8),
                    child: IconButton(
                      tooltip: l10n.controllerTitle,
                      icon:
                          const Icon(Icons.arrow_back, color: Colors.white70),
                      onPressed: _exit,
                    ),
                  ),
                ),
              ),
            if (!_exiting)
              SafeArea(
                child: Align(
                  alignment: Alignment.topRight,
                  child: Padding(
                    padding: const EdgeInsets.all(8),
                    child: Builder(
                      builder: (ctx) => IconButton(
                        tooltip: l10n.controllerRotate,
                        icon: const Icon(Icons.screen_rotation,
                            color: Colors.white70),
                        onPressed: () => _toggleOrientation(
                            MediaQuery.of(ctx).orientation),
                      ),
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _BackdropGrid extends StatelessWidget {
  const _BackdropGrid();

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        gradient: RadialGradient(
          center: Alignment.center,
          radius: 1.1,
          colors: [
            const Color(0xFF1B2030),
            const Color(0xFF0E1014).withValues(alpha: 1),
          ],
        ),
      ),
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

  // 模拟视频画面的色卡 — 颜色饱和度比真实摄像头画面高，方便看出手柄透明。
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
    // 1) 垂直滚动的渐变色带 — 模拟视频帧持续更新。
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

    // 2) 横向时间码网格 — 模拟视频里的固定参考线（像测试卡）。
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

    // 3) 中央水印 — 提醒这是占位不是真实视频。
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
            text: 'webrtc placeholder · t=${(progress * 6).toStringAsFixed(1)}s',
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

class _StatusBar extends StatelessWidget {
  const _StatusBar();

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<ControllerViewModel>();
    final l10n = context.l10n;
    final dirText = switch (vm.activeDir) {
      MoveDirection.up => l10n.dirUp,
      MoveDirection.down => l10n.dirDown,
      MoveDirection.left => l10n.dirLeft,
      MoveDirection.right => l10n.dirRight,
      null => l10n.controllerStatusIdle,
    };

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.04),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: Colors.white.withValues(alpha: 0.06)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 8,
            height: 8,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: vm.isSimulated
                  ? const Color(0xFFEFC72E)
                  : const Color(0xFF3CCB4E),
              boxShadow: [
                BoxShadow(
                  color: (vm.isSimulated
                          ? const Color(0xFFEFC72E)
                          : const Color(0xFF3CCB4E))
                      .withValues(alpha: 0.6),
                  blurRadius: 8,
                ),
              ],
            ),
          ),
          const SizedBox(width: 10),
          Text(
            vm.isSimulated ? l10n.controllerStatusOffline : dirText,
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w600,
              letterSpacing: 0.4,
            ),
          ),
          const SizedBox(width: 12),
          Text(
            l10n.controllerSubtitle,
            style: TextStyle(
              color: Colors.white.withValues(alpha: 0.55),
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }
}

class _LandscapeLayout extends StatelessWidget {
  const _LandscapeLayout();

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<ControllerViewModel>();
    final padding = MediaQuery.paddingOf(context);
    return LayoutBuilder(builder: (context, c) {
      const baseEdge = 24.0;
      const baseBottom = 24.0;
      // Symmetric insets: take the larger of left/right system insets so both
      // sides get the same visual margin (prevents right-side cutout from
      // pushing only one side inward).
      final horizontalInset = math.max(padding.left, padding.right);
      final edgeInset = baseEdge + horizontalInset;
      final bottomInset = baseBottom + padding.bottom;

      const maxPad = 180.0;
      final byHeight = c.maxHeight * 0.45;
      final byWidth = c.maxWidth * 0.28;
      final pad = math.min(maxPad, math.min(byHeight, byWidth));
      return Stack(
        children: [
          const Positioned(top: 12, left: 0, right: 0, child: Center(child: _StatusBar())),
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
            child: ActionButtonCluster(
              size: pad,
              flashing: vm.flashing,
              onTap: vm.tapAction,
            ),
          ),
        ],
      );
    });
  }
}

class _PortraitLayout extends StatelessWidget {
  const _PortraitLayout();

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<ControllerViewModel>();
    final padding = MediaQuery.paddingOf(context);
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
          const Positioned(top: 12, left: 0, right: 0, child: Center(child: _StatusBar())),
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
            child: ActionButtonCluster(
              size: pad,
              flashing: vm.flashing,
              onTap: vm.tapAction,
            ),
          ),
        ],
      );
    });
  }
}
