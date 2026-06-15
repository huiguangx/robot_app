import 'package:flutter/material.dart';

import '../../../../shared/widgets/glass_surface.dart';
import '../controller_view_model.dart';

/// 顶部中央的"远控 / 守护"模式切换 — Figma Group 3192。
///
/// 整个胶囊 148×44 是浅玻璃外壳，里面 74×44 的滑块是更亮的玻璃。
class ControlModeToggle extends StatelessWidget {
  const ControlModeToggle({
    super.key,
    required this.current,
    required this.onSelect,
    required this.remoteLabel,
    required this.guardLabel,
  });

  final ControlMode current;
  final ValueChanged<ControlMode> onSelect;
  final String remoteLabel;
  final String guardLabel;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 148,
      height: 44,
      child: GlassSurface(
        borderRadius: BorderRadius.circular(22),
        intensity: GlassIntensity.light,
        child: Stack(
          children: [
            // 滑块。
            AnimatedAlign(
              alignment: current == ControlMode.remote
                  ? Alignment.centerLeft
                  : Alignment.centerRight,
              duration: const Duration(milliseconds: 180),
              curve: Curves.easeOut,
              child: SizedBox(
                width: 74,
                height: 44,
                child: GlassSurface(
                  borderRadius: BorderRadius.circular(22),
                  intensity: GlassIntensity.strong,
                  child: const SizedBox.shrink(),
                ),
              ),
            ),
            Row(
              children: [
                Expanded(
                  child: _Half(
                    label: remoteLabel,
                    selected: current == ControlMode.remote,
                    onTap: () => onSelect(ControlMode.remote),
                  ),
                ),
                Expanded(
                  child: _Half(
                    label: guardLabel,
                    selected: current == ControlMode.guard,
                    icon: Icons.shield_outlined,
                    onTap: () => onSelect(ControlMode.guard),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _Half extends StatelessWidget {
  const _Half({
    required this.label,
    required this.selected,
    required this.onTap,
    this.icon,
  });

  final String label;
  final bool selected;
  final IconData? icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      selected: selected,
      label: label,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: Center(
          child: FittedBox(
            fit: BoxFit.scaleDown,
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (icon != null) ...[
                  Icon(
                    icon,
                    size: 16,
                    color:
                        Colors.white.withValues(alpha: selected ? 1.0 : 0.85),
                  ),
                  const SizedBox(width: 4),
                ],
                Text(
                  label,
                  style: TextStyle(
                    color:
                        Colors.white.withValues(alpha: selected ? 1.0 : 0.85),
                    fontSize: 14,
                    fontWeight: selected ? FontWeight.w600 : FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
