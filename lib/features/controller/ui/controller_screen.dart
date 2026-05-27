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

class _ControllerBodyState extends State<_ControllerBody> {
  @override
  void initState() {
    super.initState();
    _applyOrientation(context.read<ControllerViewModel>().layout);
  }

  @override
  void dispose() {
    SystemChrome.setPreferredOrientations(DeviceOrientation.values);
    super.dispose();
  }

  void _applyOrientation(ControllerLayout layout) {
    SystemChrome.setPreferredOrientations(
      layout == ControllerLayout.landscape
          ? const [
              DeviceOrientation.landscapeLeft,
              DeviceOrientation.landscapeRight,
            ]
          : const [DeviceOrientation.portraitUp],
    );
  }

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<ControllerViewModel>();
    final l10n = context.l10n;

    // Re-apply when the user toggles (physical rotate on mobile, no-op on web).
    _applyOrientation(vm.layout);

    return Scaffold(
      backgroundColor: const Color(0xFF0E1014),
      body: SafeArea(
        child: Stack(
          children: [
            const Positioned.fill(child: _BackdropGrid()),
            if (vm.layout == ControllerLayout.landscape)
              const _LandscapeLayout()
            else
              const _PortraitLayout(),
            Positioned(
              top: 8,
              left: 8,
              child: IconButton(
                tooltip: l10n.controllerTitle,
                icon: const Icon(Icons.arrow_back, color: Colors.white70),
                onPressed: () => Navigator.of(context).maybePop(),
              ),
            ),
            Positioned(
              top: 8,
              right: 8,
              child: IconButton(
                tooltip: l10n.controllerRotate,
                icon: const Icon(Icons.screen_rotation, color: Colors.white70),
                onPressed: vm.toggleLayout,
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
      // Use almost the entire short side; leave a little margin top & bottom.
      final byHeight = c.maxHeight - 72;
      final byWidth = (c.maxWidth - edge * 2 - gap) / 2;
      final pad = math.max(180.0, math.min(byHeight, byWidth));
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
      const hPad = 16.0;
      // Each pad gets roughly half the available height; cap to width so a
      // tall phone doesn't make them overflow horizontally.
      final byHeight = (c.maxHeight - 56 - 32 - 48) / 2;
      final byWidth = c.maxWidth - hPad * 2;
      final pad = math.max(180.0, math.min(byHeight, byWidth));
      return Padding(
        padding: const EdgeInsets.fromLTRB(hPad, 56, hPad, 32),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const _StatusBar(),
            const Spacer(),
            ActionButtonCluster(
              size: pad,
              flashing: vm.flashing,
              onTap: vm.tapAction,
            ),
            const Spacer(),
            JoystickPad(
              size: pad,
              activeDir: vm.activeDir,
              onMove: vm.onStickMove,
              onRelease: vm.onStickRelease,
            ),
            const Spacer(),
          ],
        ),
      );
    });
  }
}
