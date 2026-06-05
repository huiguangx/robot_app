import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:provider/provider.dart';

import 'config/app_environment.dart';
import 'config/theme.dart';
import 'config/routing.dart';
import 'l10n/app_localizations.dart';
import 'shared/locale/locale_controller.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final locale = context.watch<LocaleController>().locale;
    return MaterialApp.router(
      onGenerateTitle: (context) => AppLocalizations.of(context)!.appTitle,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      routerConfig: AppRouter.config,
      locale: locale,
      builder: (context, child) => _FlavorBanner(child: child),
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: AppLocalizations.supportedLocales,
    );
  }
}

/// Wraps the app in a corner ribbon for non-prod flavors (DEV / BETA), so a
/// build is identifiable at a glance and a test build can never be mistaken for
/// production. Prod renders [child] untouched.
class _FlavorBanner extends StatelessWidget {
  const _FlavorBanner({required this.child});

  final Widget? child;

  @override
  Widget build(BuildContext context) {
    final content = child ?? const SizedBox.shrink();
    final label = appConfig.bannerLabel;
    if (label == null) return content;
    return Banner(
      message: label,
      location: BannerLocation.topStart,
      color: appConfig.flavor == Flavor.dev
          ? Colors.red.shade700
          : Colors.deepPurple.shade400,
      child: content,
    );
  }
}
