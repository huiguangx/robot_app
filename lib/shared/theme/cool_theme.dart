import 'package:flutter/material.dart';

import '../../config/theme.dart';

/// 首页 / 探索页的冷灰主题——本地覆盖，不影响 controller / login 等页。
///
/// 取自 Figma "MINI 人形 智能宠物" 109-4653 / 109-4828：
/// - 背景：淡紫灰
/// - 卡片：中性灰
/// - 文字：深灰偏黑
abstract final class CoolPalette {
  static const cream = Color(0xFFEDEAF2);        // 屏幕背景
  static const surfaceSoft = Color(0xFFE2E0E8);  // 浅灰卡（社区/教学/网格背景）
  static const surfaceWarm = Color(0xFFD1CFD8);  // 深灰卡 / pill / 形状按钮
  static const brand = Color(0xFF1B1B1F);        // 黑胶囊
  static const brandSoft = Color(0xFFD9D7DF);
  static const accent = Color(0xFFB6B4BE);
  static const textStrong = Color(0xFF1B1B1F);
  static const textMuted = Color(0xFF8E8C95);
  static const success = Color(0xFF7BAE6E);
  static const warning = Color(0xFFD85C4A);
}

/// 在子树里把 [AppColors] 切成冷灰板。其它字段（textTheme / buttons / cards 等）
/// 继承当前 ThemeData，只覆盖颜色扩展和 ColorScheme 关键字段。
class CoolThemeScope extends StatelessWidget {
  const CoolThemeScope({super.key, required this.child});
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final base = Theme.of(context);
    const cool = AppColors(
      cream: CoolPalette.cream,
      surfaceSoft: CoolPalette.surfaceSoft,
      surfaceWarm: CoolPalette.surfaceWarm,
      brand: CoolPalette.brand,
      brandSoft: CoolPalette.brandSoft,
      accent: CoolPalette.accent,
      textStrong: CoolPalette.textStrong,
      textMuted: CoolPalette.textMuted,
      success: CoolPalette.success,
      warning: CoolPalette.warning,
    );
    final scheme = base.colorScheme.copyWith(
      surface: CoolPalette.cream,
      onSurface: CoolPalette.textStrong,
      onSurfaceVariant: CoolPalette.textMuted,
      surfaceContainerHighest: CoolPalette.surfaceWarm,
    );
    return Theme(
      data: base.copyWith(
        extensions: [cool],
        colorScheme: scheme,
        scaffoldBackgroundColor: CoolPalette.cream,
        textTheme: base.textTheme.apply(
          bodyColor: CoolPalette.textStrong,
          displayColor: CoolPalette.textStrong,
        ),
      ),
      child: child,
    );
  }
}
