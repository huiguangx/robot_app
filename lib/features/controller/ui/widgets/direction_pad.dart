import 'package:flutter/material.dart';

import '../controller_view_model.dart';

/// Figma v2：方向键。整体白瓷盘 + 4 chevron + 中央按钮，
/// 左上角散布 3 个浮在外圈的 aux 按钮（看上去像更小的播放/复位/灯泡）。
class DirectionPad extends StatelessWidget {
  const DirectionPad({
    super.key,
    required this.size,
    required this.activeDir,
    required this.onDown,
    required this.onUp,
  });

  final double size;
  final MoveDirection? activeDir;
  final ValueChanged<MoveDirection> onDown;
  final VoidCallback onUp;

  @override
  Widget build(BuildContext context) {
    final s = size / 136.0;
    const auxSize = 40.0;
    final auxS = auxSize * s;
    final extraLeft = 105 * s;
    final extraTop = 100 * s;
    final w = size + extraLeft;
    final h = size + extraTop;

    Widget aux(double dx, double dy, IconData icon) {
      final centerX = extraLeft + size / 2;
      final centerY = extraTop + size / 2;
      return Positioned(
        left: centerX + dx - auxS / 2,
        top: centerY + dy - auxS / 2,
        width: auxS,
        height: auxS,
        child: _AuxCircle(icon: icon),
      );
    }

    return SizedBox(
      width: w,
      height: h,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Positioned(
            left: extraLeft,
            top: extraTop,
            width: size,
            height: size,
            child: _Dish(activeDir: activeDir, onDown: onDown, onUp: onUp),
          ),
          aux(-48 * s, -92 * s, Icons.play_arrow_rounded),
          aux(-85 * s, -60 * s, Icons.refresh_rounded),
          aux(-103 * s, -14 * s, Icons.play_arrow_rounded),
        ],
      ),
    );
  }
}

class _Dish extends StatelessWidget {
  const _Dish({
    required this.activeDir,
    required this.onDown,
    required this.onUp,
  });

  final MoveDirection? activeDir;
  final ValueChanged<MoveDirection> onDown;
  final VoidCallback onUp;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(builder: (ctx, c) {
      final size = c.maxWidth;
      return Stack(
        alignment: Alignment.center,
        children: [
          Positioned.fill(child: CustomPaint(painter: _DishPainter())),
          // 4 个 chevron。
          _arrow(MoveDirection.up, const Alignment(0, -0.74), size,
              Icons.keyboard_arrow_up_rounded),
          _arrow(MoveDirection.right, const Alignment(0.74, 0), size,
              Icons.keyboard_arrow_right_rounded),
          _arrow(MoveDirection.down, const Alignment(0, 0.74), size,
              Icons.keyboard_arrow_down_rounded),
          _arrow(MoveDirection.left, const Alignment(-0.74, 0), size,
              Icons.keyboard_arrow_left_rounded),
          // 中央复位按钮。
          Center(
            child: Container(
              width: size * 0.21,
              height: size * 0.21,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: const RadialGradient(
                  center: Alignment(-0.3, -0.4),
                  colors: [Color(0xFFFAFBFC), Color(0xFFD8DBE0)],
                ),
                border: Border.all(
                  color: const Color(0xFFC7CBD2),
                  width: 1,
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.15),
                    blurRadius: 6,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
            ),
          ),
        ],
      );
    });
  }

  Widget _arrow(
      MoveDirection dir, Alignment a, double size, IconData icon) {
    final active = activeDir == dir;
    return Align(
      alignment: a,
      child: Listener(
        behavior: HitTestBehavior.opaque,
        onPointerDown: (_) => onDown(dir),
        onPointerUp: (_) => onUp(),
        onPointerCancel: (_) => onUp(),
        child: AnimatedScale(
          duration: const Duration(milliseconds: 90),
          scale: active ? 0.92 : 1.0,
          child: SizedBox(
            width: size * 0.22,
            height: size * 0.22,
            child: Icon(
              icon,
              size: size * 0.22,
              color: const Color(0xFF1F222A)
                  .withValues(alpha: active ? 1.0 : 0.65),
            ),
          ),
        ),
      ),
    );
  }
}

/// v2 dish — 白瓷盘 + 双层凹槽。
class _DishPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final c = size.center(Offset.zero);
    final r = size.width / 2;
    // 阴影。
    canvas.drawCircle(
      c.translate(0, 4),
      r * 0.96,
      Paint()
        ..color = Colors.black.withValues(alpha: 0.12)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 16),
    );
    // 主圆。
    canvas.drawCircle(
      c,
      r,
      Paint()
        ..shader = const RadialGradient(
          center: Alignment(-0.2, -0.3),
          colors: [Color(0xFFFFFFFF), Color(0xFFEEEFF1)],
        ).createShader(Rect.fromCircle(center: c, radius: r)),
    );
    canvas.drawCircle(
      c,
      r - 0.5,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1
        ..color = const Color(0xFFD9DCE0),
    );
    // 双层凹槽。
    final groove = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1
      ..color = const Color(0xFF1F222A).withValues(alpha: 0.10);
    canvas.drawCircle(c, r * 0.86, groove);
    canvas.drawCircle(c, r * 0.60, groove);
  }

  @override
  bool shouldRepaint(covariant _DishPainter old) => false;
}

class _AuxCircle extends StatelessWidget {
  const _AuxCircle({required this.icon});
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.10),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
        border: Border.all(
          color: const Color(0xFFE3E5E8),
          width: 1,
        ),
      ),
      child: Center(
        child: Icon(icon, size: 18, color: const Color(0xFF1F222A)),
      ),
    );
  }
}
