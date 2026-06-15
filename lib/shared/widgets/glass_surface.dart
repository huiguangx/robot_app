import 'dart:ui';

import 'package:flutter/material.dart';

/// 复用 Figma 上"白色玻璃"的视觉语言。
///
/// Figma 这套 UI 的所有控件背景都是同一套 fill 栈：
/// 1) RadialGradient(black, 0.10) — 底色微弱压暗
/// 2) White SOLID 100% — 主色
/// 3) LinearGradient(black, 0.20) 从上到下 — 顶部更亮，底部更暗
/// 加 BACKGROUND_BLUR 模拟磨砂玻璃；因为我们叠在视频上，需要 BackdropFilter。
///
/// 实际渲染时不可能 1:1 复刻 Figma 的多 fill 栈，这里用 BackdropFilter +
/// 半透明白 + 顶部高光 + 底部阴影来模拟 iOS-glass 的观感。
class GlassSurface extends StatelessWidget {
  const GlassSurface({
    super.key,
    required this.child,
    required this.borderRadius,
    this.intensity = GlassIntensity.medium,
    this.blur = 14,
  });

  final Widget child;
  final BorderRadius borderRadius;
  final GlassIntensity intensity;
  final double blur;

  @override
  Widget build(BuildContext context) {
    final spec = intensity.spec;
    return ClipRRect(
      borderRadius: borderRadius,
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: blur, sigmaY: blur),
        child: Container(
          decoration: BoxDecoration(
            borderRadius: borderRadius,
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                Colors.white.withValues(alpha: spec.topAlpha),
                Colors.white.withValues(alpha: spec.bottomAlpha),
              ],
            ),
            border: Border.all(
              color: Colors.white.withValues(alpha: spec.borderAlpha),
              width: 1,
            ),
          ),
          child: child,
        ),
      ),
    );
  }
}

class GlassSpec {
  const GlassSpec({
    required this.topAlpha,
    required this.bottomAlpha,
    required this.borderAlpha,
  });
  final double topAlpha;
  final double bottomAlpha;
  final double borderAlpha;
}

enum GlassIntensity {
  /// 浅淡 — 未选中态 / 容器外壳。
  light(GlassSpec(topAlpha: 0.16, bottomAlpha: 0.08, borderAlpha: 0.18)),

  /// 中等 — 单个图标按钮（相机 / 麦克 / 表情）。
  medium(GlassSpec(topAlpha: 0.32, bottomAlpha: 0.18, borderAlpha: 0.30)),

  /// 重 — 选中态 / 高亮按钮（画面 / 远控 / 输入TTS / 按住说话）。
  strong(GlassSpec(topAlpha: 0.55, bottomAlpha: 0.32, borderAlpha: 0.55));

  const GlassIntensity(this.spec);
  final GlassSpec spec;
}
