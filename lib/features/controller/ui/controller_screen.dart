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
            // TODO: replace with WebRTC video feed. Test pattern lets us
            // verify joystick / button transparency until the feed lands.
            const Positioned.fill(child: _TestPattern()),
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

/// Temporary stand-in for the live WebRTC video feed. Lets us eyeball
/// whether the joystick / buttons are actually transparent before the
/// real feed is wired up. Remove once WebRTC lands.
class _TestPattern extends StatelessWidget {
  const _TestPattern();

  @override
  Widget build(BuildContext context) {
    return CustomPaint(painter: _TestPatternPainter());
  }
}

class _TestPatternPainter extends CustomPainter {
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
    const cell = 80.0;
    final cols = (size.width / cell).ceil();
    final rows = (size.height / cell).ceil();
    final paint = Paint();
    for (var y = 0; y < rows; y++) {
      for (var x = 0; x < cols; x++) {
        paint.color = _palette[(x + y) % _palette.length].withValues(alpha: 0.55);
        canvas.drawRect(
          Rect.fromLTWH(x * cell, y * cell, cell, cell),
          paint,
        );
      }
    }
    final tp = TextPainter(
      text: const TextSpan(
        text: 'TEST PATTERN — webrtc placeholder',
        style: TextStyle(
          color: Colors.white,
          fontSize: 18,
          fontWeight: FontWeight.w700,
          letterSpacing: 1.2,
        ),
      ),
      textDirection: TextDirection.ltr,
    )..layout();
    tp.paint(
      canvas,
      Offset((size.width - tp.width) / 2, size.height / 2 - tp.height / 2),
    );
  }

  @override
  bool shouldRepaint(covariant _TestPatternPainter oldDelegate) => false;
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
