import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';

import '../../../shared/utils/l10n_extension.dart';
import '../../../shared/widgets/pill_button.dart';
import 'controller_view_model.dart';
import 'widgets/back_chip.dart';
import 'widgets/direction_pad.dart';
import 'widgets/joystick_pad.dart';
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
  Completer<void>? _orientationSettled;
  Size? _lastSize;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    // v2 默认进入页面是竖屏 — 设计稿优先竖屏，靠右上"旋转屏幕"切横屏。
    SystemChrome.setPreferredOrientations(const [DeviceOrientation.portraitUp]);
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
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
      _orientationSettled?.complete();
      _orientationSettled = null;
    }
    _lastSize = size;
  }

  Future<void> _toggleOrientation(Orientation current) async {
    _lastSize =
        WidgetsBinding.instance.platformDispatcher.views.first.physicalSize;
    _orientationSettled = Completer<void>();
    SystemChrome.setPreferredOrientations(
      current == Orientation.portrait
          ? const [
              DeviceOrientation.landscapeLeft,
              DeviceOrientation.landscapeRight,
            ]
          : const [DeviceOrientation.portraitUp],
    );
    await Future.any([
      _orientationSettled!.future,
      Future<void>.delayed(const Duration(milliseconds: 700)),
    ]);
  }

  Future<void> _exit() async {
    if (_exiting) return;
    final isLandscape =
        MediaQuery.of(context).orientation == Orientation.landscape;
    setState(() => _exiting = true);

    if (isLandscape) {
      _lastSize = WidgetsBinding.instance.platformDispatcher.views.first
          .physicalSize;
      _orientationSettled = Completer<void>();
      SystemChrome.setPreferredOrientations(
          const [DeviceOrientation.portraitUp]);
      await Future.any([
        _orientationSettled!.future,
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
        // v2: 灰白底，不再是黑色全屏视频。
        backgroundColor: const Color(0xFFEBEDEF),
        body: SafeArea(
          child: OrientationBuilder(
            builder: (context, orientation) =>
                orientation == Orientation.landscape
                    ? _LandscapeLayout(
                        onExit: _exit,
                        onRotate: () => _toggleOrientation(orientation),
                      )
                    : _PortraitLayout(
                        onExit: _exit,
                        onRotate: () => _toggleOrientation(orientation),
                      ),
          ),
        ),
      ),
    );
  }
}

// --- Landscape (Figma 109:4165) ---------------------------------------------

class _LandscapeLayout extends StatelessWidget {
  const _LandscapeLayout({required this.onExit, required this.onRotate});

  final VoidCallback onExit;
  final VoidCallback onRotate;

  // 横屏设计稿基准尺寸（Figma 上整页 ≈ 844×390）。
  static const double _designW = 844;
  static const double _designH = 390;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final vm = context.watch<ControllerViewModel>();

    return LayoutBuilder(builder: (context, c) {
      final scale =
          math.min(c.maxWidth / _designW, c.maxHeight / _designH);
      final w = _designW * scale;
      final h = _designH * scale;
      final dx = (c.maxWidth - w) / 2;
      final dy = (c.maxHeight - h) / 2;

      return Stack(
        children: [
          Positioned(
            left: dx,
            top: dy,
            width: w,
            height: h,
            child: FittedBox(
              fit: BoxFit.contain,
              child: SizedBox(
                width: _designW,
                height: _designH,
                child: _LandscapeCanvas(
                  vm: vm,
                  l10n: l10n,
                  onExit: onExit,
                  onRotate: onRotate,
                ),
              ),
            ),
          ),
        ],
      );
    });
  }
}

class _LandscapeCanvas extends StatelessWidget {
  const _LandscapeCanvas({
    required this.vm,
    required this.l10n,
    required this.onExit,
    required this.onRotate,
  });

  final ControllerViewModel vm;
  final dynamic l10n;
  final VoidCallback onExit;
  final VoidCallback onRotate;

  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        // 返回。
        Positioned(
          left: 16,
          top: 12,
          child: BackChip(onTap: onExit, tooltip: l10n.controllerTitle),
        ),

        // 状态行（延迟/网络/电量）。
        Positioned(
          left: 547,
          top: 25,
          child: StatusReadout(
            latency: l10n.controllerLatency(vm.latencyMs),
            network: l10n.controllerNetwork,
            battery: l10n.controllerBattery,
          ),
        ),

        // 右上：收纳 + 旋转屏幕。
        Positioned(
          right: 80,
          top: 80,
          child: PillButton(
            label: l10n.controllerStow,
            size: PillSize.medium,
            onTap: vm.stow,
          ),
        ),
        Positioned(
          right: 16,
          top: 80,
          child: _SquareIconButton(
            icon: Icons.screen_rotation_rounded,
            tooltip: l10n.controllerRotateScreen,
            onTap: onRotate,
          ),
        ),

        // 左侧：相机/摄像 + 缩略图（v2 取消缩略图，但 SideToolStack 会
        // 处理无 thumbnail 的情况; 这里只放 camera/mic 两个圆图标）。
        Positioned(
          left: 76,
          top: 95,
          child: _LeftIconStack(
            cameraOn: vm.cameraOn,
            micOn: vm.micOn,
            onToggleCamera: vm.toggleCamera,
            onToggleMic: vm.toggleMic,
            cameraTooltip: l10n.controllerCamera,
            micTooltip: l10n.controllerMicrophone,
          ),
        ),

        // 中央视频区 — 按用户要求不实现，留出空间。
        // 视觉占位：什么都不画（背景灰白）。

        // 左下：摇杆 + 站/蹲 pill。
        Positioned(
          left: 88,
          top: 192,
          child: JoystickPad(
            size: 200,
            activeDir: vm.activeDir,
            onMove: vm.onStickMove,
            onRelease: vm.onStickRelease,
          ),
        ),
        // 站 pill — 摇杆右上方。
        Positioned(
          left: 286,
          top: 175,
          child: PillButton(
            label: l10n.controllerStand,
            size: PillSize.medium,
            color: vm.posture == Posture.stand
                ? const Color(0xFFFFE45C)
                : Colors.white,
            onTap: () => vm.togglePosture(Posture.stand),
          ),
        ),
        Positioned(
          left: 320,
          top: 220,
          child: PillButton(
            label: l10n.controllerCrouch,
            size: PillSize.medium,
            color: vm.posture == Posture.crouch
                ? const Color(0xFFFFE45C)
                : Colors.white,
            onTap: () => vm.togglePosture(Posture.crouch),
          ),
        ),

        // 右下方向键。
        Positioned(
          left: 640 - 105,
          top: 192 - 100,
          child: DirectionPad(
            size: 200,
            activeDir: vm.dpadDir,
            onDown: vm.onDpadDown,
            onUp: vm.onDpadUp,
          ),
        ),

        // 底部中央：动作库。
        Positioned(
          left: 295,
          right: 295,
          bottom: 24,
          child: PillButton(
            label: l10n.controllerActionLibrary,
            size: PillSize.medium,
            suffix: Icon(
              vm.actionLibraryOpen
                  ? Icons.keyboard_arrow_down_rounded
                  : Icons.keyboard_arrow_up_rounded,
            ),
            onTap: vm.toggleActionLibrary,
          ),
        ),
      ],
    );
  }
}

// --- Portrait (Figma 109:4432) ----------------------------------------------

class _PortraitLayout extends StatelessWidget {
  const _PortraitLayout({required this.onExit, required this.onRotate});

  final VoidCallback onExit;
  final VoidCallback onRotate;

  static const double _designW = 393;
  static const double _designH = 852;

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<ControllerViewModel>();
    final l10n = context.l10n;

    return LayoutBuilder(builder: (context, c) {
      final scale =
          math.min(c.maxWidth / _designW, c.maxHeight / _designH);
      final w = _designW * scale;
      final h = _designH * scale;
      final dx = (c.maxWidth - w) / 2;
      final dy = (c.maxHeight - h) / 2;
      return Stack(
        children: [
          Positioned(
            left: dx,
            top: dy,
            width: w,
            height: h,
            child: FittedBox(
              fit: BoxFit.contain,
              child: SizedBox(
                width: _designW,
                height: _designH,
                child: _PortraitCanvas(
                  vm: vm,
                  l10n: l10n,
                  onExit: onExit,
                  onRotate: onRotate,
                ),
              ),
            ),
          ),
        ],
      );
    });
  }
}

class _PortraitCanvas extends StatelessWidget {
  const _PortraitCanvas({
    required this.vm,
    required this.l10n,
    required this.onExit,
    required this.onRotate,
  });

  final ControllerViewModel vm;
  final dynamic l10n;
  final VoidCallback onExit;
  final VoidCallback onRotate;

  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        // 顶栏：返回 + 标题。
        Positioned(
          left: 16,
          top: 14,
          child: GestureDetector(
            onTap: onExit,
            behavior: HitTestBehavior.opaque,
            child: const Padding(
              padding: EdgeInsets.all(8),
              child: Icon(Icons.chevron_left_rounded,
                  size: 28, color: Color(0xFF1F222A)),
            ),
          ),
        ),
        Positioned(
          left: 0,
          right: 0,
          top: 18,
          child: Center(
            child: Text(
              l10n.controllerTitlePortrait,
              style: const TextStyle(
                color: Color(0xFF1F222A),
                fontSize: 18,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ),

        // 视频区。
        Positioned(
          left: 16,
          right: 16,
          top: 60,
          height: 320,
          child: _PortraitVideoArea(
            videoOpen: vm.videoOpen,
            onToggleVideo: vm.toggleVideo,
            onRotate: onRotate,
            cameraOn: vm.cameraOn,
            micOn: vm.micOn,
            onToggleCamera: vm.toggleCamera,
            onToggleMic: vm.toggleMic,
            l10n: l10n,
          ),
        ),

        // 视频区底下：动作库 + 收纳 + 急停。
        Positioned(
          left: 16,
          right: 16,
          top: 396,
          child: Row(
            children: [
              PillButton(
                label: l10n.controllerActionLibrary,
                size: PillSize.medium,
                suffix: Icon(
                  vm.actionLibraryOpen
                      ? Icons.keyboard_arrow_up_rounded
                      : Icons.keyboard_arrow_down_rounded,
                ),
                onTap: vm.toggleActionLibrary,
              ),
              const SizedBox(width: 12),
              PillButton(
                label: l10n.controllerStow,
                size: PillSize.medium,
                onTap: vm.stow,
              ),
              const Spacer(),
              PillButton(
                label: l10n.controllerEStop,
                size: PillSize.medium,
                color: const Color(0xFFFF4866),
                foreground: Colors.white,
                pressedHighlight: vm.eStopArmed,
                onTap: vm.triggerEStop,
              ),
            ],
          ),
        ),

        // 摇杆 — 中央偏下。
        Positioned(
          left: 96,
          top: 540,
          child: JoystickPad(
            size: 200,
            activeDir: vm.activeDir,
            onMove: vm.onStickMove,
            onRelease: vm.onStickRelease,
          ),
        ),

        // D-pad aux — 摇杆左上方 (3 个 chevron 圆)。这里直接复用 DirectionPad
        // 渲染会显得拥挤；竖屏取一组小的左上 chevron 群。
        Positioned(
          left: 24,
          top: 480,
          child: _CornerChevronCluster(
            activeDir: vm.dpadDir,
            onDown: vm.onDpadDown,
            onUp: vm.onDpadUp,
          ),
        ),

        // 站 / 蹲 — 摇杆右侧。
        Positioned(
          right: 24,
          top: 528,
          child: PillButton(
            label: l10n.controllerStand,
            size: PillSize.medium,
            color: vm.posture == Posture.stand
                ? const Color(0xFFFFE45C)
                : Colors.white,
            onTap: () => vm.togglePosture(Posture.stand),
          ),
        ),
        Positioned(
          right: 24,
          top: 580,
          child: PillButton(
            label: l10n.controllerCrouch,
            size: PillSize.medium,
            color: vm.posture == Posture.crouch
                ? const Color(0xFFFFE45C)
                : Colors.white,
            onTap: () => vm.togglePosture(Posture.crouch),
          ),
        ),

        // 左转 / 右转 — 底部纵向胶囊。
        Positioned(
          left: 16,
          bottom: 32,
          width: 60,
          height: 168,
          child: _VerticalPill(
            label: l10n.controllerTurnLeft,
            onHoldStart: () => vm.onDpadDown(MoveDirection.left),
            onHoldEnd: vm.onDpadUp,
          ),
        ),
        Positioned(
          right: 16,
          bottom: 32,
          width: 60,
          height: 168,
          child: _VerticalPill(
            label: l10n.controllerTurnRight,
            onHoldStart: () => vm.onDpadDown(MoveDirection.right),
            onHoldEnd: vm.onDpadUp,
          ),
        ),
      ],
    );
  }
}

// --- Helpers ----------------------------------------------------------------

class _SquareIconButton extends StatelessWidget {
  const _SquareIconButton({
    required this.icon,
    required this.tooltip,
    required this.onTap,
  });

  final IconData icon;
  final String tooltip;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: tooltip,
      child: Semantics(
        button: true,
        label: tooltip,
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: onTap,
          child: Container(
            width: 56,
            height: 44,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(14),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.10),
                  blurRadius: 8,
                  offset: const Offset(0, 3),
                ),
              ],
            ),
            child: Icon(icon, size: 22, color: const Color(0xFF1F222A)),
          ),
        ),
      ),
    );
  }
}

class _LeftIconStack extends StatelessWidget {
  const _LeftIconStack({
    required this.cameraOn,
    required this.micOn,
    required this.onToggleCamera,
    required this.onToggleMic,
    required this.cameraTooltip,
    required this.micTooltip,
  });

  final bool cameraOn;
  final bool micOn;
  final VoidCallback onToggleCamera;
  final VoidCallback onToggleMic;
  final String cameraTooltip;
  final String micTooltip;

  @override
  Widget build(BuildContext context) {
    Widget btn(IconData icon, String tooltip, VoidCallback onTap) {
      return Tooltip(
        message: tooltip,
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: onTap,
          child: Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.white,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.08),
                  blurRadius: 6,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Icon(icon, size: 22, color: const Color(0xFF1F222A)),
          ),
        ),
      );
    }

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        btn(
          cameraOn
              ? Icons.photo_camera_outlined
              : Icons.no_photography_outlined,
          cameraTooltip,
          onToggleCamera,
        ),
        const SizedBox(height: 12),
        btn(
          micOn ? Icons.videocam_outlined : Icons.videocam_off_outlined,
          micTooltip,
          onToggleMic,
        ),
      ],
    );
  }
}

class _PortraitVideoArea extends StatelessWidget {
  const _PortraitVideoArea({
    required this.videoOpen,
    required this.onToggleVideo,
    required this.onRotate,
    required this.cameraOn,
    required this.micOn,
    required this.onToggleCamera,
    required this.onToggleMic,
    required this.l10n,
  });

  final bool videoOpen;
  final VoidCallback onToggleVideo;
  final VoidCallback onRotate;
  final bool cameraOn;
  final bool micOn;
  final VoidCallback onToggleCamera;
  final VoidCallback onToggleMic;
  final dynamic l10n;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFF1F222A),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          // 顶部右侧延迟/网络/电量 — 浮在视频上。
          Positioned(
            right: 16,
            top: 16,
            child: DefaultTextStyle.merge(
              style: const TextStyle(
                color: Colors.white,
                fontSize: 13,
                fontWeight: FontWeight.w500,
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(l10n.controllerLatency(188)),
                  const SizedBox(width: 12),
                  Text(l10n.controllerNetwork),
                  const SizedBox(width: 12),
                  Text(l10n.controllerBattery),
                ],
              ),
            ),
          ),

          // 中央按钮 — 视频未打开时显示"打开画面 →"，打开时按用户要求不渲染
          // 真实视频卡片。
          if (!videoOpen)
            Center(
              child: PillButton(
                label: l10n.controllerOpenVideo,
                size: PillSize.medium,
                color: const Color(0xFFFFE45C),
                suffix: const Icon(Icons.arrow_forward_rounded),
                onTap: onToggleVideo,
              ),
            ),
          // 已打开时给个浮在视频上的"关闭画面"按钮。
          if (videoOpen)
            Positioned(
              left: 0,
              right: 0,
              bottom: 16,
              child: Center(
                child: PillButton(
                  label: l10n.controllerCloseVideo,
                  size: PillSize.medium,
                  onTap: onToggleVideo,
                ),
              ),
            ),

          // 视频左下：相机 + 摄像。
          Positioned(
            left: 12,
            bottom: 12,
            child: Column(
              children: [
                _BlackChip(
                  icon: cameraOn
                      ? Icons.photo_camera_outlined
                      : Icons.no_photography_outlined,
                  onTap: onToggleCamera,
                ),
                const SizedBox(height: 8),
                _BlackChip(
                  icon: micOn
                      ? Icons.videocam_outlined
                      : Icons.videocam_off_outlined,
                  onTap: onToggleMic,
                ),
              ],
            ),
          ),

          // 视频右下：旋转屏幕。
          Positioned(
            right: 12,
            bottom: 12,
            child: _VideoRotateButton(
              tooltip: l10n.controllerRotateScreen,
              onTap: onRotate,
            ),
          ),
        ],
      ),
    );
  }
}

/// 视频区右下的"旋转屏幕"按钮 — 白底圆按钮 + 阴影 + 居中图标。
class _VideoRotateButton extends StatelessWidget {
  const _VideoRotateButton({required this.tooltip, required this.onTap});

  final String tooltip;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: tooltip,
      child: Semantics(
        button: true,
        label: tooltip,
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: onTap,
          child: Container(
            width: 44,
            height: 44,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.white,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.18),
                  blurRadius: 8,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: const Icon(
              Icons.screen_rotation_rounded,
              size: 22,
              color: Color(0xFF1F222A),
            ),
          ),
        ),
      ),
    );
  }
}

class _BlackChip extends StatelessWidget {
  const _BlackChip({required this.icon, required this.onTap});
  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Container(
        width: 40,
        height: 40,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: Colors.white.withValues(alpha: 0.18),
        ),
        child: Icon(icon, size: 20, color: Colors.white),
      ),
    );
  }
}

class _VerticalPill extends StatelessWidget {
  const _VerticalPill({
    required this.label,
    required this.onHoldStart,
    required this.onHoldEnd,
  });

  final String label;
  final VoidCallback onHoldStart;
  final VoidCallback onHoldEnd;

  @override
  Widget build(BuildContext context) {
    return Listener(
      behavior: HitTestBehavior.opaque,
      onPointerDown: (_) => onHoldStart(),
      onPointerUp: (_) => onHoldEnd(),
      onPointerCancel: (_) => onHoldEnd(),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(30),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.10),
              blurRadius: 8,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        alignment: Alignment.center,
        child: Text(
          label.split('').join('\n'),
          textAlign: TextAlign.center,
          style: const TextStyle(
            color: Color(0xFF1F222A),
            fontSize: 16,
            fontWeight: FontWeight.w600,
            height: 1.15,
          ),
        ),
      ),
    );
  }
}

/// 竖屏左上的小 chevron 群（只有 3 个，比横屏 D-pad 简化）。
class _CornerChevronCluster extends StatelessWidget {
  const _CornerChevronCluster({
    required this.activeDir,
    required this.onDown,
    required this.onUp,
  });

  final MoveDirection? activeDir;
  final ValueChanged<MoveDirection> onDown;
  final VoidCallback onUp;

  @override
  Widget build(BuildContext context) {
    Widget btn(IconData icon, MoveDirection dir, double dx, double dy) {
      final active = activeDir == dir;
      return Positioned(
        left: dx,
        top: dy,
        child: Listener(
          behavior: HitTestBehavior.opaque,
          onPointerDown: (_) => onDown(dir),
          onPointerUp: (_) => onUp(),
          onPointerCancel: (_) => onUp(),
          child: AnimatedScale(
            scale: active ? 0.92 : 1.0,
            duration: const Duration(milliseconds: 90),
            child: Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.08),
                    blurRadius: 6,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Icon(icon, size: 22, color: const Color(0xFF1F222A)),
            ),
          ),
        ),
      );
    }

    return SizedBox(
      width: 120,
      height: 110,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          btn(Icons.play_arrow_rounded, MoveDirection.up, 32, 0),
          btn(Icons.refresh_rounded, MoveDirection.down, 0, 36),
          btn(Icons.play_arrow_rounded, MoveDirection.left, 60, 50),
        ],
      ),
    );
  }
}
