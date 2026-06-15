import 'package:flutter/material.dart';

import '../../../../shared/widgets/glass_surface.dart';

/// 左侧的工具栈：相机 + 麦克 + 右侧缩略图。
///
/// Figma 上的布局：
///   - 相机 (84,95) 40×40
///   - 麦克 (84,147) 40×40
///   - 缩略图 (130,85) 56×56 — 在相机的右上方
class SideToolStack extends StatelessWidget {
  const SideToolStack({
    super.key,
    required this.cameraOn,
    required this.micOn,
    required this.onToggleCamera,
    required this.onToggleMic,
    required this.cameraTooltip,
    required this.micTooltip,
    required this.thumbnailTooltip,
    this.thumbnail,
    this.onTapThumbnail,
  });

  final bool cameraOn;
  final bool micOn;
  final VoidCallback onToggleCamera;
  final VoidCallback onToggleMic;
  final VoidCallback? onTapThumbnail;
  final String cameraTooltip;
  final String micTooltip;
  final String thumbnailTooltip;

  /// 缩略图占位 — 没有素材时画一个柔和的渐变。
  final Widget? thumbnail;

  @override
  Widget build(BuildContext context) {
    // 整体在 Figma 上覆盖到 (84,85)~(186,187) 的区域 = 102×102。
    return SizedBox(
      width: 102,
      height: 102,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          // 相机。
          Positioned(
            left: 0,
            top: 10, // 95-85
            width: 40,
            height: 40,
            child: _Tool(
              icon: cameraOn
                  ? Icons.videocam_rounded
                  : Icons.videocam_off_rounded,
              tooltip: cameraTooltip,
              onTap: onToggleCamera,
            ),
          ),
          // 麦克。
          Positioned(
            left: 0,
            top: 62, // 147-85
            width: 40,
            height: 40,
            child: _Tool(
              icon: micOn ? Icons.mic_rounded : Icons.mic_off_rounded,
              tooltip: micTooltip,
              onTap: onToggleMic,
            ),
          ),
          // 缩略图 — 右上。
          Positioned(
            left: 46, // 130-84
            top: 0, // 85-85
            width: 56,
            height: 56,
            child: _Thumbnail(
              tooltip: thumbnailTooltip,
              onTap: onTapThumbnail,
              child: thumbnail,
            ),
          ),
        ],
      ),
    );
  }
}

class _Tool extends StatelessWidget {
  const _Tool({
    required this.icon,
    required this.tooltip,
    required this.onTap,
  });

  final IconData icon;
  final String tooltip;
  final VoidCallback onTap;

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
          child: GlassSurface(
            borderRadius: BorderRadius.circular(20),
            intensity: GlassIntensity.medium,
            child: Center(
              child: Icon(icon, size: 22, color: Colors.white),
            ),
          ),
        ),
      ),
    );
  }
}

class _Thumbnail extends StatelessWidget {
  const _Thumbnail({
    required this.tooltip,
    required this.onTap,
    required this.child,
  });

  final String tooltip;
  final VoidCallback? onTap;
  final Widget? child;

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
          child: Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(14),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.40),
                  blurRadius: 8,
                  offset: const Offset(0, 2),
                ),
              ],
              gradient: const LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [Color(0xFF6FB5FF), Color(0xFF95D6F2)],
              ),
              border: Border.all(
                color: Colors.white.withValues(alpha: 0.45),
                width: 1.5,
              ),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(13),
              child: child ??
                  const Center(
                    child: Icon(
                      Icons.beach_access_rounded,
                      size: 26,
                      color: Color(0xFF4A8FBF),
                    ),
                  ),
            ),
          ),
        ),
      ),
    );
  }
}
