import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../utils/theme_extension.dart';
import 'mascot_cat_glyph.dart';

/// 三 tab 顶层底部导航：黑色胶囊带圆形 notch + 白色凸起按钮。
///
/// 跟 Figma 109-4653 / 109-4828 的导航条 1:1 对齐——胶囊里底层只画两个未选中
/// icon，选中 tab 的位置在胶囊顶部挖一个圆 notch 让背景透出来，再叠一颗白色
/// 圆形按钮浮在 notch 上。
///
/// 仅依赖三个 [AppNavItem]，调用方负责持有 currentIndex 与 onChanged。
enum AppNavTab { home, explore, profile }

class AppNavItem {
  const AppNavItem({required this.tab, required this.icon, required this.label});
  final AppNavTab tab;
  final Widget icon;
  final String label;
}

class AppBottomNavBar extends StatelessWidget {
  const AppBottomNavBar({
    super.key,
    required this.items,
    required this.currentIndex,
    required this.onChanged,
  }) : assert(items.length == 3, '底部导航固定 3 个 tab');

  final List<AppNavItem> items;
  final int currentIndex;
  final ValueChanged<int> onChanged;

  static const double _pillHeight = 56;
  static const double _knobDiameter = 64;
  static const double _knobLift = 14; // 凸起出胶囊的距离
  static const double _sideInset = 24;
  static const double _bottomGap = 18; // 胶囊底部和 safe area 之间的呼吸空间

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final mediaBottom = MediaQuery.viewPaddingOf(context).bottom;
    final pillColor = colors.textStrong; // dark caramel ~黑
    final knobColor = colors.cream;

    return SizedBox(
      height: _pillHeight + _knobLift + mediaBottom + _bottomGap,
      child: Padding(
        padding: EdgeInsets.fromLTRB(
            _sideInset, 0, _sideInset, mediaBottom + _bottomGap),
        child: LayoutBuilder(
          builder: (context, constraints) {
            final w = constraints.maxWidth;
            final slotWidth = w / 3;
            final knobCenterX = slotWidth * (currentIndex + 0.5);

            return Stack(
              clipBehavior: Clip.none,
              children: [
                // 黑色胶囊（顶部带 notch）
                Positioned(
                  left: 0,
                  right: 0,
                  bottom: 0,
                  height: _pillHeight,
                  child: CustomPaint(
                    painter: _NotchedPillPainter(
                      color: pillColor,
                      knobCenterX: knobCenterX,
                      knobDiameter: _knobDiameter,
                    ),
                  ),
                ),
                // 三个 tab 命中区——只画未选中态 icon
                Positioned(
                  left: 0,
                  right: 0,
                  bottom: 0,
                  height: _pillHeight,
                  child: Row(
                    children: [
                      for (var i = 0; i < items.length; i++)
                        Expanded(
                          child: _NavSlot(
                            item: items[i],
                            selected: i == currentIndex,
                            onTap: () => onChanged(i),
                            inactiveColor: colors.cream.withValues(alpha: 0.55),
                          ),
                        ),
                    ],
                  ),
                ),
                // 白色凸起按钮 — 选中 tab 的高亮形态
                Positioned(
                  left: knobCenterX - _knobDiameter / 2,
                  bottom: _pillHeight - _knobDiameter / 2 + _knobLift,
                  child: _SelectedKnob(
                    color: knobColor,
                    icon: items[currentIndex].icon,
                    iconColor: colors.textStrong,
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}

class _NavSlot extends StatelessWidget {
  const _NavSlot({
    required this.item,
    required this.selected,
    required this.onTap,
    required this.inactiveColor,
  });

  final AppNavItem item;
  final bool selected;
  final VoidCallback onTap;
  final Color inactiveColor;

  @override
  Widget build(BuildContext context) {
    // 选中态的 icon 由凸起白圆负责渲染，这里留空但仍要响应点击。
    return Semantics(
      button: true,
      selected: selected,
      label: item.label,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: Center(
          child: AnimatedOpacity(
            duration: const Duration(milliseconds: 180),
            opacity: selected ? 0 : 1,
            child: IconTheme.merge(
              data: IconThemeData(color: inactiveColor, size: 24),
              child: item.icon,
            ),
          ),
        ),
      ),
    );
  }
}

class _SelectedKnob extends StatelessWidget {
  const _SelectedKnob({
    required this.color,
    required this.icon,
    required this.iconColor,
  });

  final Color color;
  final Widget icon;
  final Color iconColor;

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 220),
      curve: Curves.easeOutCubic,
      width: AppBottomNavBar._knobDiameter,
      height: AppBottomNavBar._knobDiameter,
      decoration: BoxDecoration(
        color: color,
        shape: BoxShape.circle,
        boxShadow: [
          BoxShadow(
            blurRadius: 14,
            offset: const Offset(0, 4),
            color: Colors.black.withValues(alpha: 0.16),
          ),
        ],
      ),
      child: Center(
        child: IconTheme.merge(
          data: IconThemeData(color: iconColor, size: 30),
          child: icon,
        ),
      ),
    );
  }
}

class _NotchedPillPainter extends CustomPainter {
  _NotchedPillPainter({
    required this.color,
    required this.knobCenterX,
    required this.knobDiameter,
  });

  final Color color;
  final double knobCenterX;
  final double knobDiameter;

  @override
  void paint(Canvas canvas, Size size) {
    final pill = Path()
      ..addRRect(RRect.fromRectAndRadius(
        Offset.zero & size,
        Radius.circular(size.height / 2),
      ));

    // notch 的圆比按钮稍大一点点，让按钮和胶囊之间留一道细缝。
    final notch = Path()
      ..addOval(Rect.fromCircle(
        center: Offset(knobCenterX, 0),
        radius: knobDiameter / 2 + 4,
      ));

    final shape = Path.combine(PathOperation.difference, pill, notch);

    canvas.drawShadow(shape, Colors.black.withValues(alpha: 0.4), 8, true);
    canvas.drawPath(shape, Paint()..color = color);
  }

  @override
  bool shouldRepaint(covariant _NotchedPillPainter old) {
    return old.color != color ||
        old.knobCenterX != knobCenterX ||
        old.knobDiameter != knobDiameter;
  }
}

/// 三个 tab 的图标——用 CustomPainter 画，避免拉外部资源。
abstract final class AppNavIcons {
  static const home = MascotCatGlyph();
  static const explore = _CompassIcon();
  static const profile = _HexIcon();
}

class _CompassIcon extends StatelessWidget {
  const _CompassIcon();
  @override
  Widget build(BuildContext context) {
    final color = IconTheme.of(context).color ?? Colors.black;
    final size = IconTheme.of(context).size ?? 24;
    return SizedBox.square(
      dimension: size,
      child: CustomPaint(painter: _CompassIconPainter(color: color)),
    );
  }
}

class _CompassIconPainter extends CustomPainter {
  _CompassIconPainter({required this.color});
  final Color color;
  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    final cx = w / 2;
    final cy = h / 2;
    final p = Paint()..color = color;

    // 外环
    canvas.drawCircle(
      Offset(cx, cy),
      w * 0.46,
      Paint()
        ..color = color
        ..style = PaintingStyle.stroke
        ..strokeWidth = w * 0.06,
    );
    // 四向尖角
    final star = Path();
    final r = w * 0.46;
    final s = w * 0.10;
    star
      ..moveTo(cx, cy - r)
      ..lineTo(cx + s, cy - s)
      ..lineTo(cx + r, cy)
      ..lineTo(cx + s, cy + s)
      ..lineTo(cx, cy + r)
      ..lineTo(cx - s, cy + s)
      ..lineTo(cx - r, cy)
      ..lineTo(cx - s, cy - s)
      ..close();
    canvas.drawPath(star, p);
  }

  @override
  bool shouldRepaint(covariant _CompassIconPainter old) => old.color != color;
}

class _HexIcon extends StatelessWidget {
  const _HexIcon();
  @override
  Widget build(BuildContext context) {
    final color = IconTheme.of(context).color ?? Colors.black;
    final size = IconTheme.of(context).size ?? 24;
    return SizedBox.square(
      dimension: size,
      child: CustomPaint(painter: _HexIconPainter(color: color)),
    );
  }
}

class _HexIconPainter extends CustomPainter {
  _HexIconPainter({required this.color});
  final Color color;
  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    final cx = w / 2;
    final cy = h / 2;
    final r = w * 0.42;

    final hex = Path();
    for (var i = 0; i < 6; i++) {
      final angle = -math.pi / 2 + i * math.pi / 3;
      final x = cx + r * math.cos(angle);
      final y = cy + r * math.sin(angle);
      if (i == 0) {
        hex.moveTo(x, y);
      } else {
        hex.lineTo(x, y);
      }
    }
    hex.close();
    canvas.drawPath(hex, Paint()..color = color);

    // 一道斜杠
    final slash = Paint()
      ..color = color == Colors.black
          ? Colors.white.withValues(alpha: 0.9)
          : const Color(0xFF1F1612).withValues(alpha: 0.85)
      ..strokeWidth = w * 0.07
      ..strokeCap = StrokeCap.round;
    canvas.drawLine(
      Offset(cx - r * 0.55, cy + r * 0.35),
      Offset(cx + r * 0.55, cy - r * 0.35),
      slash,
    );
  }

  @override
  bool shouldRepaint(covariant _HexIconPainter old) => old.color != color;
}
