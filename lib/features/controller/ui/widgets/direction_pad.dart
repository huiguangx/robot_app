import 'package:flutter/material.dart';

import '../../../../shared/widgets/glass_surface.dart';
import '../controller_view_model.dart';

/// 右下角的 D-pad — 对应 Figma 右 controller_Left frame + Group 1601。
///
/// 视觉构成：
/// 1) 大白玻璃圆 dish (136×136)
/// 2) 4 个 chevron 紧贴外圈
/// 3) 内部更亮的圆（径向高光）
/// 4) 中心 28×28 的白色"复位"按钮
/// 5) 左上方 3 个 40×40 的辅助玻璃小圆（速度/视角/灯光占位）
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
    // 设计稿 size=136。aux 圆相对 D-pad 中心的偏移取自 Figma：
    // 437 (-85,-60), 438 (-103,-14), 439 (-48,-92)。我们以 size/136 缩放。
    final s = size / 136.0;
    const auxSize = 40.0;
    final auxS = auxSize * s;
    // Stack 的额外左 / 上空间（让 aux 圆能定位到 dish 之外，而不被裁掉）。
    final extraLeft = 105 * s;
    final extraTop = 100 * s;
    final w = size + extraLeft;
    final h = size + extraTop;

    Widget aux(double dx, double dy, IconData icon) {
      // (dx, dy) 是 aux 中心相对 dish 中心的偏移（dx 负值 = 在左侧）。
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
          // D-pad 主体 — 锚到右下。
          Positioned(
            left: extraLeft,
            top: extraTop,
            width: size,
            height: size,
            child: _Dish(activeDir: activeDir, onDown: onDown, onUp: onUp),
          ),
          aux(-48 * s, -92 * s, Icons.tune_rounded),
          aux(-85 * s, -60 * s, Icons.refresh_rounded),
          aux(-103 * s, -14 * s, Icons.flashlight_on_outlined),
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
          // 外光晕。
          Positioned.fill(
            child: CustomPaint(painter: _DishPainter()),
          ),
          // 内部亮圆 — 径向高光。
          Center(
            child: Container(
              width: size * 0.78,
              height: size * 0.78,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.white.withValues(alpha: 0.32),
                    Colors.white.withValues(alpha: 0.18),
                  ],
                ),
                border: Border.all(
                  color: Colors.white.withValues(alpha: 0.50),
                  width: 1,
                ),
              ),
            ),
          ),
          // 4 个 chevron。
          _arrow(MoveDirection.up, const Alignment(0, -0.86), size,
              Icons.keyboard_arrow_up_rounded),
          _arrow(MoveDirection.right, const Alignment(0.86, 0), size,
              Icons.keyboard_arrow_right_rounded),
          _arrow(MoveDirection.down, const Alignment(0, 0.86), size,
              Icons.keyboard_arrow_down_rounded),
          _arrow(MoveDirection.left, const Alignment(-0.86, 0), size,
              Icons.keyboard_arrow_left_rounded),
          // 中心圆 — 28×28 白色"复位"按钮。
          Center(
            child: Container(
              width: size * 0.21,
              height: size * 0.21,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white.withValues(alpha: 0.55),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.25),
                    blurRadius: 6,
                  ),
                ],
              ),
              alignment: Alignment.center,
              child: Icon(
                Icons.center_focus_strong_rounded,
                size: size * 0.13,
                color: Colors.white.withValues(alpha: 0.95),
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
              color: Colors.white
                  .withValues(alpha: active ? 1.0 : 0.95),
              shadows: const [
                Shadow(color: Colors.black54, blurRadius: 4),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _DishPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final c = size.center(Offset.zero);
    final r = size.width / 2;
    // 外光晕。
    canvas.drawCircle(
      c,
      r * 1.32,
      Paint()
        ..color = Colors.white.withValues(alpha: 0.06)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 18),
    );
    // 外圈 — 浅玻璃。
    canvas.drawCircle(
      c,
      r,
      Paint()
        ..shader = LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Colors.white.withValues(alpha: 0.22),
            Colors.white.withValues(alpha: 0.10),
          ],
        ).createShader(Rect.fromCircle(center: c, radius: r)),
    );
    canvas.drawCircle(
      c,
      r - 0.5,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1
        ..color = Colors.white.withValues(alpha: 0.35),
    );
  }

  @override
  bool shouldRepaint(covariant _DishPainter old) => false;
}

class _AuxCircle extends StatelessWidget {
  const _AuxCircle({required this.icon});
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return GlassSurface(
      borderRadius: BorderRadius.circular(40),
      intensity: GlassIntensity.medium,
      child: Center(
        child: Icon(icon, color: Colors.white, size: 18),
      ),
    );
  }
}
