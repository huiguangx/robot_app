import 'package:flutter/material.dart';

import '../../../../shared/widgets/glass_surface.dart';
import '../controller_view_model.dart';

/// 顶栏三个 capture tab：画面 / 收音 / 对讲。
///
/// Figma 上每个 tab 都是 48×48 圆角 ≥半径（cornerRadius=82 → 完全圆角），
/// 选中态填充"白玻璃"，未选中只有文字。
class CaptureTabBar extends StatelessWidget {
  const CaptureTabBar({
    super.key,
    required this.current,
    required this.onSelect,
    required this.labels,
  });

  final CaptureTab current;
  final ValueChanged<CaptureTab> onSelect;
  final Map<CaptureTab, String> labels;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        for (final t in CaptureTab.values) ...[
          _TabChip(
            label: labels[t]!,
            selected: current == t,
            onTap: () => onSelect(t),
          ),
          if (t != CaptureTab.values.last) const SizedBox(width: 14),
        ],
      ],
    );
  }
}

class _TabChip extends StatelessWidget {
  const _TabChip({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final inner = Container(
      width: 48,
      height: 48,
      alignment: Alignment.center,
      child: Text(
        label,
        style: TextStyle(
          color: Colors.white.withValues(alpha: selected ? 1.0 : 0.92),
          fontSize: 14,
          fontWeight: selected ? FontWeight.w600 : FontWeight.w500,
        ),
      ),
    );
    return Semantics(
      button: true,
      selected: selected,
      label: label,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: selected
            ? GlassSurface(
                borderRadius: BorderRadius.circular(24),
                intensity: GlassIntensity.strong,
                child: inner,
              )
            : inner,
      ),
    );
  }
}

/// 左上角的圆形返回按钮，对应 Figma Group 3011。
///
/// 白玻璃圆形容器 + 浅色 chevron。
class BackChip extends StatelessWidget {
  const BackChip({super.key, required this.onTap, this.tooltip});

  final VoidCallback onTap;
  final String? tooltip;

  @override
  Widget build(BuildContext context) {
    final btn = GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: SizedBox(
        width: 48,
        height: 48,
        child: GlassSurface(
          borderRadius: BorderRadius.circular(24),
          intensity: GlassIntensity.medium,
          child: const Center(
            child: Icon(
              Icons.chevron_left,
              color: Colors.white,
              size: 22,
            ),
          ),
        ),
      ),
    );
    return tooltip == null ? btn : Tooltip(message: tooltip!, child: btn);
  }
}
