import 'package:flutter/material.dart';

/// 左上角的圆形返回按钮 — 白瓷胶囊。
///
/// 文件名沿用 capture_tab_bar 是为了保留 git 历史；v1 设计稿里这文件
/// 还放过 CaptureTabBar，v2 已删掉，现在只剩这一个组件。
class BackChip extends StatelessWidget {
  const BackChip({super.key, required this.onTap, this.tooltip});

  final VoidCallback onTap;
  final String? tooltip;

  @override
  Widget build(BuildContext context) {
    final btn = GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: Container(
        width: 48,
        height: 48,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.10),
              blurRadius: 8,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: const Icon(
          Icons.chevron_left_rounded,
          color: Color(0xFF1F222A),
          size: 24,
        ),
      ),
    );
    return tooltip == null ? btn : Tooltip(message: tooltip!, child: btn);
  }
}
