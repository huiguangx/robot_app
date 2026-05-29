import 'package:flutter/material.dart';

/// Cozy cream design tokens for the companion robot app.
///
/// Light = bright kitchen morning, dark = caramel night light.
/// Read via `Theme.of(context).extension<AppColors>()` or the
/// `BuildContext` shortcuts in `lib/shared/utils/theme_extension.dart`.
@immutable
class AppColors extends ThemeExtension<AppColors> {
  const AppColors({
    required this.cream,
    required this.surfaceSoft,
    required this.surfaceWarm,
    required this.brand,
    required this.brandSoft,
    required this.accent,
    required this.textStrong,
    required this.textMuted,
    required this.success,
    required this.warning,
  });

  final Color cream;        // background
  final Color surfaceSoft;  // surface
  final Color surfaceWarm;  // surfaceVariant
  final Color brand;        // primary
  final Color brandSoft;    // primary container
  final Color accent;       // secondary, mood/highlight
  final Color textStrong;   // onBackground
  final Color textMuted;    // onSurfaceVariant
  final Color success;
  final Color warning;

  static const light = AppColors(
    cream: Color(0xFFFFF6EC),
    surfaceSoft: Color(0xFFFFE9D2),
    surfaceWarm: Color(0xFFF5DEC3),
    brand: Color(0xFFE8945C),
    brandSoft: Color(0xFFFFD4AC),
    accent: Color(0xFFFF8B7B),
    textStrong: Color(0xFF3A2A1F),
    textMuted: Color(0xFF8B5A2B),
    success: Color(0xFF7BAE6E),
    warning: Color(0xFFD85C4A),
  );

  static const dark = AppColors(
    cream: Color(0xFF1F1612),
    surfaceSoft: Color(0xFF2C1F18),
    surfaceWarm: Color(0xFF3A2A1F),
    brand: Color(0xFFFFB874),
    brandSoft: Color(0xFF4A3424),
    accent: Color(0xFFFFA08C),
    textStrong: Color(0xFFFFE9D2),
    textMuted: Color(0xFFE8945C),
    success: Color(0xFF8FCB80),
    warning: Color(0xFFFF8068),
  );

  @override
  AppColors copyWith({
    Color? cream,
    Color? surfaceSoft,
    Color? surfaceWarm,
    Color? brand,
    Color? brandSoft,
    Color? accent,
    Color? textStrong,
    Color? textMuted,
    Color? success,
    Color? warning,
  }) {
    return AppColors(
      cream: cream ?? this.cream,
      surfaceSoft: surfaceSoft ?? this.surfaceSoft,
      surfaceWarm: surfaceWarm ?? this.surfaceWarm,
      brand: brand ?? this.brand,
      brandSoft: brandSoft ?? this.brandSoft,
      accent: accent ?? this.accent,
      textStrong: textStrong ?? this.textStrong,
      textMuted: textMuted ?? this.textMuted,
      success: success ?? this.success,
      warning: warning ?? this.warning,
    );
  }

  @override
  AppColors lerp(ThemeExtension<AppColors>? other, double t) {
    if (other is! AppColors) return this;
    return AppColors(
      cream: Color.lerp(cream, other.cream, t)!,
      surfaceSoft: Color.lerp(surfaceSoft, other.surfaceSoft, t)!,
      surfaceWarm: Color.lerp(surfaceWarm, other.surfaceWarm, t)!,
      brand: Color.lerp(brand, other.brand, t)!,
      brandSoft: Color.lerp(brandSoft, other.brandSoft, t)!,
      accent: Color.lerp(accent, other.accent, t)!,
      textStrong: Color.lerp(textStrong, other.textStrong, t)!,
      textMuted: Color.lerp(textMuted, other.textMuted, t)!,
      success: Color.lerp(success, other.success, t)!,
      warning: Color.lerp(warning, other.warning, t)!,
    );
  }
}

/// Border radius and elevation tokens.
abstract final class AppShapes {
  static const radiusS = 10.0;
  static const radiusM = 14.0;
  static const radiusL = 18.0;
  static const radiusXL = 22.0;

  static List<BoxShadow> shadow(Color seed) => [
        BoxShadow(
          blurRadius: 16,
          offset: const Offset(0, 6),
          color: seed.withValues(alpha: 0.12),
        ),
      ];
}

abstract final class AppTheme {
  static ThemeData get light => _build(AppColors.light, Brightness.light);
  static ThemeData get dark => _build(AppColors.dark, Brightness.dark);

  static ThemeData _build(AppColors c, Brightness brightness) {
    final scheme = ColorScheme(
      brightness: brightness,
      primary: c.brand,
      onPrimary: c.cream,
      primaryContainer: c.brandSoft,
      onPrimaryContainer: c.textStrong,
      secondary: c.accent,
      onSecondary: c.cream,
      secondaryContainer: c.surfaceWarm,
      onSecondaryContainer: c.textStrong,
      tertiary: c.accent,
      onTertiary: c.cream,
      error: c.warning,
      onError: c.cream,
      surface: c.cream,
      onSurface: c.textStrong,
      surfaceContainerHighest: c.surfaceWarm,
      onSurfaceVariant: c.textMuted,
      outline: c.textMuted.withValues(alpha: 0.3),
      outlineVariant: c.textMuted.withValues(alpha: 0.15),
    );

    final base = ThemeData(
      colorScheme: scheme,
      useMaterial3: true,
      scaffoldBackgroundColor: c.cream,
      fontFamily: _platformRoundedFont,
    );

    return base.copyWith(
      extensions: [c],
      textTheme: base.textTheme
          .apply(bodyColor: c.textStrong, displayColor: c.textStrong)
          .copyWith(
            displayLarge: TextStyle(
                fontSize: 32, fontWeight: FontWeight.w800, height: 1.05),
            displayMedium: TextStyle(
                fontSize: 28, fontWeight: FontWeight.w800, height: 1.1),
            titleLarge: TextStyle(
                fontSize: 20, fontWeight: FontWeight.w700, height: 1.2),
            titleMedium: TextStyle(
                fontSize: 16, fontWeight: FontWeight.w700, height: 1.3),
            bodyLarge: TextStyle(
                fontSize: 15, fontWeight: FontWeight.w500, height: 1.45),
            bodyMedium: TextStyle(
                fontSize: 14, fontWeight: FontWeight.w500, height: 1.45),
            labelLarge: TextStyle(
                fontSize: 14, fontWeight: FontWeight.w700, letterSpacing: 0.2),
            labelMedium: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                letterSpacing: 0.4,
                color: c.textMuted),
          ),
      appBarTheme: AppBarTheme(
        backgroundColor: c.cream,
        foregroundColor: c.textStrong,
        elevation: 0,
        centerTitle: false,
        titleTextStyle: TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.w800,
          color: c.textStrong,
          fontFamily: _platformRoundedFont,
        ),
      ),
      iconTheme: IconThemeData(color: c.textMuted, size: 22),
      dividerColor: c.textMuted.withValues(alpha: 0.12),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: c.brand,
          foregroundColor: brightness == Brightness.light
              ? c.cream
              : c.textStrong,
          minimumSize: const Size.fromHeight(52),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppShapes.radiusM),
          ),
          textStyle: const TextStyle(fontSize: 15, fontWeight: FontWeight.w800),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: c.brand,
          side: BorderSide(color: c.brand.withValues(alpha: 0.5), width: 1.5),
          minimumSize: const Size.fromHeight(52),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppShapes.radiusM),
          ),
          textStyle: const TextStyle(fontSize: 15, fontWeight: FontWeight.w700),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: c.textMuted,
          textStyle: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
        ),
      ),
      cardTheme: CardThemeData(
        color: c.surfaceSoft,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppShapes.radiusXL),
        ),
        margin: EdgeInsets.zero,
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: c.surfaceSoft,
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
        hintStyle: TextStyle(color: c.textMuted.withValues(alpha: 0.7)),
        labelStyle: TextStyle(color: c.textMuted),
        prefixIconColor: c.textMuted,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppShapes.radiusM),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppShapes.radiusM),
          borderSide: BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppShapes.radiusM),
          borderSide: BorderSide(color: c.brand, width: 1.5),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppShapes.radiusM),
          borderSide: BorderSide(color: c.warning, width: 1.5),
        ),
      ),
      progressIndicatorTheme: ProgressIndicatorThemeData(
        color: c.brand,
        linearTrackColor: c.surfaceWarm,
      ),
    );
  }

  // System rounded fallback — PingFang SC on iOS/macOS, system default elsewhere.
  // Avoids pulling google_fonts for the first cut.
  static const _platformRoundedFont = null;
}
