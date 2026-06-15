import 'package:flutter/material.dart';

import '../../../../shared/widgets/glass_surface.dart';

/// 底部"输入TTS / 按住说话 / 表情"工具条，对应 Figma Group 3641。
///
/// 视觉构成：两个独立的 94×48 白色胶囊，相邻 6px 间距；右侧 48×48 圆形
/// 的聊天气泡按钮 + 16×16 红点（在按钮右上角外面）。
class IntercomBar extends StatelessWidget {
  const IntercomBar({
    super.key,
    required this.ttsHint,
    required this.holdToTalkLabel,
    required this.emojiTooltip,
    this.onTapTts,
    this.onHoldStart,
    this.onHoldEnd,
    this.onTapEmoji,
  });

  final String ttsHint;
  final String holdToTalkLabel;
  final String emojiTooltip;
  final VoidCallback? onTapTts;
  final VoidCallback? onHoldStart;
  final VoidCallback? onHoldEnd;
  final VoidCallback? onTapEmoji;

  @override
  Widget build(BuildContext context) {
    // 整条 265×51（红点凸出 3px）。布局：[94 TTS][12 间距][94 按住说话][12 间距][48 emoji]
    return SizedBox(
      width: 265,
      height: 51,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          // 输入 TTS。
          Positioned(
            left: 0,
            top: 3,
            child: _TextPill(
              icon: Icons.keyboard_alt_outlined,
              label: ttsHint,
              onTap: onTapTts,
            ),
          ),
          // 按住说话。
          Positioned(
            left: 106,
            top: 3,
            child: _TextPill(
              icon: Icons.mic_none_rounded,
              label: holdToTalkLabel,
              onHoldStart: onHoldStart,
              onHoldEnd: onHoldEnd,
            ),
          ),
          // emoji / 聊天按钮。
          Positioned(
            left: 212,
            top: 3,
            child: _ChatButton(
              tooltip: emojiTooltip,
              onTap: onTapEmoji,
            ),
          ),
          // 红点。Figma 上 (541,297) 相对 (292,297) 的位置 = (249, 0)。
          const Positioned(
            left: 249,
            top: 0,
            child: _RedDot(),
          ),
        ],
      ),
    );
  }
}

class _TextPill extends StatelessWidget {
  const _TextPill({
    required this.icon,
    required this.label,
    this.onTap,
    this.onHoldStart,
    this.onHoldEnd,
  });

  final IconData icon;
  final String label;
  final VoidCallback? onTap;
  final VoidCallback? onHoldStart;
  final VoidCallback? onHoldEnd;

  @override
  Widget build(BuildContext context) {
    final inner = SizedBox(
      width: 94,
      height: 48,
      child: GlassSurface(
        borderRadius: BorderRadius.circular(24),
        intensity: GlassIntensity.strong,
        child: Center(
          child: FittedBox(
            fit: BoxFit.scaleDown,
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(icon,
                    size: 16, color: Colors.white.withValues(alpha: 0.95)),
                const SizedBox(width: 6),
                Text(
                  label,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
    if (onHoldStart != null || onHoldEnd != null) {
      return Listener(
        behavior: HitTestBehavior.opaque,
        onPointerDown: (_) => onHoldStart?.call(),
        onPointerUp: (_) => onHoldEnd?.call(),
        onPointerCancel: (_) => onHoldEnd?.call(),
        child: inner,
      );
    }
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: inner,
    );
  }
}

class _ChatButton extends StatelessWidget {
  const _ChatButton({required this.tooltip, required this.onTap});
  final String tooltip;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: tooltip,
      child: Semantics(
        button: true,
        label: tooltip,
        child: GestureDetector(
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
                  Icons.chat_bubble_outline_rounded,
                  color: Colors.white,
                  size: 22,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _RedDot extends StatelessWidget {
  const _RedDot();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 16,
      height: 16,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: const Color(0xFFFF4866), // Figma red dot 255,72,102
        border: Border.all(
          color: Colors.white.withValues(alpha: 0.85),
          width: 1.5,
        ),
      ),
    );
  }
}
