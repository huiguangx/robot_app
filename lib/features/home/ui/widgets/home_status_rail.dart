import 'package:flutter/material.dart';

import '../../../../shared/utils/theme_extension.dart';

/// 首页左侧浮动状态指示栏：
/// 信号 / 蓝牙 / 分隔线 / 闪电 / 电量条 / 百分比数字。
///
/// 数据先用静态 mock，后续接 transport 层之后再绑 VM。
class HomeStatusRail extends StatelessWidget {
  const HomeStatusRail({
    super.key,
    required this.batteryPercent,
    this.signalLevel = 4,
    this.bluetoothOn = true,
    this.charging = true,
  });

  final int batteryPercent; // 0-100
  final int signalLevel;    // 0-4
  final bool bluetoothOn;
  final bool charging;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final muted = colors.textStrong;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 6),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          _SignalGlyph(level: signalLevel, color: muted),
          const SizedBox(height: 18),
          Icon(Icons.bluetooth_rounded,
              color: bluetoothOn ? muted : muted.withValues(alpha: 0.3),
              size: 22),
          const SizedBox(height: 14),
          Container(
            width: 22,
            height: 1,
            color: muted.withValues(alpha: 0.4),
          ),
          const SizedBox(height: 14),
          Icon(Icons.bolt_rounded,
              color: charging ? muted : muted.withValues(alpha: 0.3),
              size: 22),
          const SizedBox(height: 8),
          _BatteryBars(percent: batteryPercent, color: muted),
          const SizedBox(height: 6),
          Text(
            '$batteryPercent',
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w800,
              color: muted,
            ),
          ),
        ],
      ),
    );
  }
}

class _SignalGlyph extends StatelessWidget {
  const _SignalGlyph({required this.level, required this.color});
  final int level;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 24,
      height: 18,
      child: CustomPaint(
        painter: _SignalPainter(
          level: level.clamp(0, 4),
          color: color,
        ),
      ),
    );
  }
}

class _SignalPainter extends CustomPainter {
  _SignalPainter({required this.level, required this.color});
  final int level;
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    const bars = 4;
    final gap = size.width * 0.12;
    final barW = (size.width - gap * (bars - 1)) / bars;
    for (var i = 0; i < bars; i++) {
      final h = size.height * (0.3 + 0.18 * i);
      final x = i * (barW + gap);
      final rect = Rect.fromLTWH(x, size.height - h, barW, h);
      final paint = Paint()
        ..color = i < level ? color : color.withValues(alpha: 0.25);
      canvas.drawRRect(
        RRect.fromRectAndRadius(rect, const Radius.circular(1.5)),
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant _SignalPainter old) =>
      old.level != level || old.color != color;
}

class _BatteryBars extends StatelessWidget {
  const _BatteryBars({required this.percent, required this.color});
  final int percent;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 24,
      height: 30,
      child: CustomPaint(
        painter: _BatteryBarsPainter(
          fraction: percent / 100,
          color: color,
        ),
      ),
    );
  }
}

class _BatteryBarsPainter extends CustomPainter {
  _BatteryBarsPainter({required this.fraction, required this.color});
  final double fraction;
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    const segments = 5;
    const gap = 2.0;
    final segH = (size.height - gap * (segments - 1)) / segments;
    final fillCount = (segments * fraction).round().clamp(0, segments);

    for (var i = 0; i < segments; i++) {
      // i 从顶向下；电量从底部累计，所以底部 fillCount 格是亮的。
      final filled = i >= segments - fillCount;
      final y = i * (segH + gap);
      final rect = Rect.fromLTWH(0, y, size.width, segH);
      canvas.drawRRect(
        RRect.fromRectAndRadius(rect, const Radius.circular(2)),
        Paint()..color = filled ? color : color.withValues(alpha: 0.18),
      );
    }
  }

  @override
  bool shouldRepaint(covariant _BatteryBarsPainter old) =>
      old.fraction != fraction || old.color != color;
}
