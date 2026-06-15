import 'package:flutter/material.dart';

import '../../../../shared/utils/theme_extension.dart';

/// "远程守护 / 运动控制" 那两个手绘形状按钮。Figma 给的是不规则贴纸形，
/// 这里用 Path 近似复刻：左侧三角圆角片，右侧四瓣云朵片。
///
/// 当 [svgAsset] 提供时，优先使用 SVG（需要 flutter_svg 依赖 + 资源声明）。
/// 当前以 placeholder painter 兜底，等设计师把 SVG 导出到 assets 后再切换。
enum HomeShapeKind { triangle, cloud }

class HomeActionShape extends StatelessWidget {
  const HomeActionShape({
    super.key,
    required this.kind,
    required this.label,
    required this.onTap,
  });

  final HomeShapeKind kind;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final t = context.textTheme;
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: AspectRatio(
        aspectRatio: 1,
        child: Stack(
          alignment: Alignment.bottomCenter,
          children: [
            Positioned.fill(
              child: CustomPaint(
                painter: _ShapePainter(
                  kind: kind,
                  fill: colors.surfaceWarm,
                  shadow: colors.textStrong.withValues(alpha: 0.08),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(bottom: 14),
              child: Text(
                label,
                style: t.titleMedium?.copyWith(
                  color: colors.textStrong,
                  fontWeight: FontWeight.w800,
                  letterSpacing: 1.5,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ShapePainter extends CustomPainter {
  _ShapePainter({required this.kind, required this.fill, required this.shadow});
  final HomeShapeKind kind;
  final Color fill;
  final Color shadow;

  @override
  void paint(Canvas canvas, Size size) {
    final path = switch (kind) {
      HomeShapeKind.triangle => _trianglePath(size),
      HomeShapeKind.cloud => _cloudPath(size),
    };
    canvas.drawShadow(path, shadow, 12, true);
    canvas.drawPath(path, Paint()..color = fill);
  }

  Path _trianglePath(Size size) {
    final w = size.width;
    final h = size.height;
    // 钝化等腰三角，左下圆角较大，右下圆角中等，顶尖偏右——和 Figma 那张贴纸
    // 微微向右倾的姿态对齐。
    final p = Path();
    p.moveTo(w * 0.12, h * 0.86);
    p.quadraticBezierTo(w * 0.02, h * 0.94, w * 0.16, h * 0.94);
    p.lineTo(w * 0.86, h * 0.92);
    p.quadraticBezierTo(w * 1.02, h * 0.90, w * 0.92, h * 0.78);
    p.lineTo(w * 0.62, h * 0.16);
    p.quadraticBezierTo(w * 0.55, h * -0.02, w * 0.48, h * 0.12);
    p.lineTo(w * 0.16, h * 0.78);
    p.quadraticBezierTo(w * 0.06, h * 0.90, w * 0.12, h * 0.86);
    p.close();
    return p;
  }

  Path _cloudPath(Size size) {
    final w = size.width;
    final h = size.height;
    // 顶部 3 个隆起 + 底部 2 个柔和瓣，整体偏方使下沿更平稳。
    final path = Path();
    final cx = w * 0.5;
    final cy = h * 0.58;
    final lobes = <(Offset, double)>[
      (Offset(cx - w * 0.32, cy - h * 0.04), w * 0.26),
      (Offset(cx - w * 0.10, cy - h * 0.30), w * 0.30),
      (Offset(cx + w * 0.20, cy - h * 0.24), w * 0.28),
      (Offset(cx + w * 0.30, cy + h * 0.02), w * 0.24),
      (Offset(cx + w * 0.06, cy + h * 0.18), w * 0.26),
      (Offset(cx - w * 0.22, cy + h * 0.16), w * 0.26),
    ];
    for (final (center, r) in lobes) {
      path.addOval(Rect.fromCircle(center: center, radius: r));
    }
    // 中央填充让瓣之间不留缝。
    path.addOval(
      Rect.fromCircle(center: Offset(cx, cy), radius: w * 0.30),
    );
    return path;
  }

  @override
  bool shouldRepaint(covariant _ShapePainter old) =>
      old.kind != kind || old.fill != fill || old.shadow != shadow;
}
