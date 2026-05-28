import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';

import '../../../data/repositories/robot_repository.dart';
import '../../../shared/utils/l10n_extension.dart';
import 'controller_view_model.dart';
import 'widgets/action_button_cluster.dart';
import 'widgets/joystick_pad.dart';

class ControllerScreen extends StatelessWidget {
  const ControllerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (ctx) {
        // Repository is provided in main.dart, but tolerate its absence so the
        // screen still works in pure-UI previews / simulated mode.
        RobotRepository? repo;
        try {
          repo = ctx.read<RobotRepository>();
        } catch (_) {
          repo = null;
        }
        return ControllerViewModel(repository: repo);
      },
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
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    SystemChrome.setPreferredOrientations(const [DeviceOrientation.portraitUp]);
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
        body: SafeArea(
          child: Stack(
            children: [
              const Positioned.fill(child: _BackdropGrid()),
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
                Positioned(
                  top: 8,
                  left: 8,
                  child: IconButton(
                    tooltip: l10n.controllerTitle,
                    icon: const Icon(Icons.arrow_back, color: Colors.white70),
                    onPressed: _exit,
                  ),
                ),
              if (!_exiting)
                Positioned(
                  top: 8,
                  right: 8,
                  child: Builder(
                    builder: (ctx) => IconButton(
                      tooltip: l10n.controllerRotate,
                      icon: const Icon(Icons.screen_rotation,
                          color: Colors.white70),
                      onPressed: () =>
                          _toggleOrientation(MediaQuery.of(ctx).orientation),
                    ),
                  ),
                ),
            ],
          ),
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
    return LayoutBuilder(builder: (context, c) {
      const edge = 24.0;
      const gap = 16.0;
      const maxPad = 260.0;
      final byHeight = c.maxHeight - 96;
      final byWidth = (c.maxWidth - edge * 2 - gap) / 2;
      final pad = math.min(maxPad, math.min(byHeight, byWidth));
      return Stack(
        children: [
          const Positioned(top: 12, left: 0, right: 0, child: Center(child: _StatusBar())),
          Align(
            alignment: Alignment.centerLeft,
            child: Padding(
              padding: const EdgeInsets.only(left: edge),
              child: JoystickPad(
                size: pad,
                activeDir: vm.activeDir,
                onMove: vm.onStickMove,
                onRelease: vm.onStickRelease,
              ),
            ),
          ),
          Align(
            alignment: Alignment.centerRight,
            child: Padding(
              padding: const EdgeInsets.only(right: edge),
              child: ActionButtonCluster(
                size: pad,
                flashing: vm.flashing,
                onTap: vm.tapAction,
              ),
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
    return LayoutBuilder(builder: (context, c) {
      const edge = 16.0;
      const gap = 12.0;
      const bottomInset = 24.0;
      const maxPad = 200.0;
      final byWidth = (c.maxWidth - edge * 2 - gap) / 2;
      final byHeight = c.maxHeight * 0.42;
      final pad = math.min(maxPad, math.min(byWidth, byHeight));
      return Stack(
        children: [
          const Positioned(top: 12, left: 0, right: 0, child: Center(child: _StatusBar())),
          Positioned(
            left: edge,
            bottom: bottomInset,
            child: JoystickPad(
              size: pad,
              activeDir: vm.activeDir,
              onMove: vm.onStickMove,
              onRelease: vm.onStickRelease,
            ),
          ),
          Positioned(
            right: edge,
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
