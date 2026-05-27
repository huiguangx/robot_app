import 'package:flutter/widgets.dart';

import '../../../l10n/app_localizations.dart';

class OnboardingStep {
  final String Function(AppLocalizations l10n) title;
  final String Function(AppLocalizations l10n) hint;
  final IconData icon;

  const OnboardingStep({
    required this.title,
    required this.hint,
    required this.icon,
  });
}
