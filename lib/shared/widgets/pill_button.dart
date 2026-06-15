import 'package:flutter/material.dart';

/// Figma v2 设计稿里反复出现的"白瓷胶囊"按钮 — 不透明白底 + 圆角 + 阴影。
///
/// 与 GlassSurface 不同：这个按钮不依赖背景模糊，是落地的实体面，多见于
/// 底部工具区（动作库 / 收纳 / 急停 / 站 / 蹲 / 左转 / 右转）。
class PillButton extends StatelessWidget {
  const PillButton({
    super.key,
    this.label,
    this.icon,
    this.suffix,
    this.color = const Color(0xFFFFFFFF),
    this.foreground = const Color(0xFF1F222A),
    this.borderColor,
    this.size = PillSize.medium,
    this.selected = false,
    this.pressedHighlight = false,
    this.onTap,
    this.onHoldStart,
    this.onHoldEnd,
    this.semanticsLabel,
  }) : assert(label != null || icon != null);

  final String? label;
  final IconData? icon;

  /// 可选尾标（比如 "动作库 ^" 里的 ^）。
  final Widget? suffix;

  final Color color;
  final Color foreground;
  final Color? borderColor;
  final PillSize size;
  final bool selected;
  final bool pressedHighlight;
  final VoidCallback? onTap;
  final VoidCallback? onHoldStart;
  final VoidCallback? onHoldEnd;
  final String? semanticsLabel;

  @override
  Widget build(BuildContext context) {
    final spec = size.spec;
    final radius = spec.height / 2;
    final body = AnimatedContainer(
      duration: const Duration(milliseconds: 100),
      height: spec.height,
      padding: EdgeInsets.symmetric(horizontal: spec.padH),
      decoration: BoxDecoration(
        color: pressedHighlight
            ? Color.lerp(color, Colors.black, 0.06)
            : color,
        borderRadius: BorderRadius.circular(radius),
        border: borderColor == null
            ? null
            : Border.all(color: borderColor!, width: 1),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: selected ? 0.20 : 0.10),
            blurRadius: selected ? 14 : 8,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Center(
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (icon != null)
              Icon(icon, size: spec.icon, color: foreground),
            if (icon != null && label != null) SizedBox(width: spec.gap),
            if (label != null)
              Text(
                label!,
                style: TextStyle(
                  color: foreground,
                  fontSize: spec.font,
                  fontWeight: FontWeight.w600,
                  height: 1.0,
                ),
              ),
            if (suffix != null) ...[
              SizedBox(width: spec.gap),
              IconTheme.merge(
                data: IconThemeData(color: foreground, size: spec.icon),
                child: suffix!,
              ),
            ],
          ],
        ),
      ),
    );
    final wrapped = Semantics(
      button: true,
      label: semanticsLabel ?? label,
      child: onHoldStart != null || onHoldEnd != null
          ? Listener(
              behavior: HitTestBehavior.opaque,
              onPointerDown: (_) => onHoldStart?.call(),
              onPointerUp: (_) => onHoldEnd?.call(),
              onPointerCancel: (_) => onHoldEnd?.call(),
              child: body,
            )
          : GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: onTap,
              child: body,
            ),
    );
    return wrapped;
  }
}

class PillSpec {
  const PillSpec({
    required this.height,
    required this.padH,
    required this.font,
    required this.icon,
    required this.gap,
  });
  final double height;
  final double padH;
  final double font;
  final double icon;
  final double gap;
}

enum PillSize {
  small(PillSpec(height: 36, padH: 16, font: 13, icon: 14, gap: 4)),
  medium(PillSpec(height: 44, padH: 20, font: 15, icon: 16, gap: 6)),
  large(PillSpec(height: 56, padH: 28, font: 16, icon: 18, gap: 8));

  const PillSize(this.spec);
  final PillSpec spec;
}
