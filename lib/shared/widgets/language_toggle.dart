import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../l10n/app_localizations.dart';
import '../locale/locale_controller.dart';
import '../utils/l10n_extension.dart';

class LanguageToggle extends StatelessWidget {
  const LanguageToggle({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = context.read<LocaleController>();
    return TextButton.icon(
      onPressed: () => controller.toggle(AppLocalizations.supportedLocales),
      icon: const Icon(Icons.language, size: 18),
      label: Text(context.l10n.languageLabel),
    );
  }
}
