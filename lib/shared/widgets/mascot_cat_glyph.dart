import 'package:flutter/material.dart';

/// 黑白小猫吉祥物——首页 robot chip 和底部 nav 选中态共用。
///
/// 这是占位实现，等设计师导出真正的 SVG（assets/svg/mascot/cat.svg）后，
/// 整个文件只需把 build 改成 `SvgPicture.asset(...)`。其它调用点不变。
///
/// 背景圆是可选的：
/// - 在 robot chip 里传 `background: Colors.white`，从黑胶囊里凸出一张白脸
/// - 在 nav bar 里不传，让外层（白圆 / 黑胶囊）透过来，五官响应 `IconTheme`
class MascotCatGlyph extends StatelessWidget {
  const MascotCatGlyph({
    super.key,
    this.size,
    this.background,
    this.foreground,
  });

  /// 整体外圆直径。null 时撑满父容器。
  final double? size;

  /// 背景圆色（白脸主体）。null 表示不画背景，让外层透出来。
  final Color? background;

  /// 五官颜色（耳/眼/嘴）。null 时取 [IconTheme] 的 color。
  final Color? foreground;

  @override
  Widget build(BuildContext context) {
    final fg = foreground ?? IconTheme.of(context).color ?? Colors.black;
    final dim = size ?? IconTheme.of(context).size;
    final paint = CustomPaint(
      painter: _CatPainter(background: background, foreground: fg),
    );
    if (dim != null) {
      return SizedBox.square(dimension: dim, child: paint);
    }
    return paint;
  }
}

class _CatPainter extends CustomPainter {
  _CatPainter({required this.background, required this.foreground});

  final Color? background;
  final Color foreground;

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    final cx = w / 2;
    final cy = h / 2;

    // 白脸主体——一个略矮的圆
    if (background != null) {
      final headRect = Rect.fromCenter(
        center: Offset(cx, cy + h * 0.04),
        width: w * 0.86,
        height: h * 0.86,
      );
      canvas.drawOval(headRect, Paint()..color = background!);
    }

    // 两只三角猫耳——尖朝上略外撇
    final earPaint = Paint()..color = foreground;
    final earL = Path()
      ..moveTo(w * 0.15, h * 0.40)
      ..lineTo(w * 0.18, h * 0.05)
      ..lineTo(w * 0.42, h * 0.28)
      ..close();
    final earR = Path()
      ..moveTo(w * 0.85, h * 0.40)
      ..lineTo(w * 0.82, h * 0.05)
      ..lineTo(w * 0.58, h * 0.28)
      ..close();
    canvas.drawPath(earL, earPaint);
    canvas.drawPath(earR, earPaint);

    // 两只圆眼睛
    final eye = Paint()..color = foreground;
    canvas.drawCircle(Offset(w * 0.36, cy + h * 0.02), w * 0.075, eye);
    canvas.drawCircle(Offset(w * 0.64, cy + h * 0.02), w * 0.075, eye);

    // 高光（仅当有底色时画——透明背景上画白点会显得脏）
    if (background != null) {
      final hl = Paint()..color = background!;
      canvas.drawCircle(
          Offset(w * 0.38, cy - h * 0.005), w * 0.018, hl);
      canvas.drawCircle(
          Offset(w * 0.66, cy - h * 0.005), w * 0.018, hl);
    }

    // 嘴 — 一道淡淡的微笑弧
    final mouth = Paint()
      ..color = foreground
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round
      ..strokeWidth = w * 0.025;
    final mouthRect = Rect.fromCenter(
      center: Offset(cx, cy + h * 0.20),
      width: w * 0.18,
      height: w * 0.10,
    );
    canvas.drawArc(mouthRect, 0.3, 3.14 - 0.6, false, mouth);
  }

  @override
  bool shouldRepaint(covariant _CatPainter old) =>
      old.background != background || old.foreground != foreground;
}
