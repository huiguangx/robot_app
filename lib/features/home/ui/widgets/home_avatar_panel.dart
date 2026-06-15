import 'package:flutter/material.dart';

import '../../../../shared/utils/theme_extension.dart';

/// 中间一大块白色区域 — 代表"虚拟形象"占位 + 右上 Hi 气泡 + 底部"成长陪伴"小药丸。
class HomeAvatarPanel extends StatelessWidget {
  const HomeAvatarPanel({
    super.key,
    required this.placeholderText,
    required this.greetingText,
    required this.companionText,
    this.onCompanionTap,
  });

  final String placeholderText;
  final String greetingText;
  final String companionText;
  final VoidCallback? onCompanionTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final t = context.textTheme;
    return AspectRatio(
      aspectRatio: 0.78,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          // 主体白卡——边缘融入背景，仅微弱阴影衬托
          Positioned.fill(
            child: Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
              ),
              alignment: Alignment.center,
              child: Text(
                placeholderText,
                style: t.titleLarge?.copyWith(
                  color: colors.textMuted.withValues(alpha: 0.55),
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ),
          // Hi~你好 对话气泡（右上，尾巴朝左下指向中央）
          Positioned(
            top: 36,
            right: 24,
            child: _SpeechBubble(text: greetingText),
          ),
          // 成长陪伴 pill（底部居中）
          Positioned(
            left: 0,
            right: 0,
            bottom: 28,
            child: Center(
              child: _CompanionPill(
                text: companionText,
                onTap: onCompanionTap,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _SpeechBubble extends StatelessWidget {
  const _SpeechBubble({required this.text});
  final String text;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final t = context.textTheme;
    // Hi 气泡：浅灰底，深字，便于在白色"虚拟形象"卡上读出来。
    final bubbleColor = colors.surfaceSoft;
    return CustomPaint(
      painter: _BubbleTailPainter(color: bubbleColor),
      child: Container(
        padding: const EdgeInsets.fromLTRB(18, 10, 18, 12),
        decoration: BoxDecoration(
          color: bubbleColor,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Text(
          text,
          style: t.titleMedium?.copyWith(
            color: colors.textStrong,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
    );
  }
}

class _BubbleTailPainter extends CustomPainter {
  _BubbleTailPainter({required this.color});
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    // 尾巴在气泡左下，朝下方略偏左指出。
    final tail = Path()
      ..moveTo(14, size.height - 2)
      ..lineTo(8, size.height + 10)
      ..lineTo(26, size.height - 2)
      ..close();
    canvas.drawPath(tail, Paint()..color = color);
  }

  @override
  bool shouldRepaint(covariant _BubbleTailPainter old) => old.color != color;
}

class _CompanionPill extends StatelessWidget {
  const _CompanionPill({required this.text, this.onTap});
  final String text;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final t = context.textTheme;
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(24),
        child: Ink(
          decoration: BoxDecoration(
            color: colors.surfaceWarm.withValues(alpha: 0.85),
            borderRadius: BorderRadius.circular(24),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 14),
          child: Text(
            text,
            style: t.titleMedium?.copyWith(
              color: colors.textStrong,
              fontWeight: FontWeight.w800,
            ),
          ),
        ),
      ),
    );
  }
}
