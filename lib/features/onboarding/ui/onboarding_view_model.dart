import 'package:flutter/material.dart';

import '../../../l10n/app_localizations.dart';
import '../../../shared/utils/base_view_model.dart';
import 'onboarding_step.dart';

class OnboardingViewModel extends BaseViewModel {
  static const steps = <OnboardingStep>[
    OnboardingStep(
      title: _step1Title,
      hint: _step1Hint,
      icon: Icons.smart_toy,
    ),
    OnboardingStep(
      title: _step2Title,
      hint: _step2Hint,
      icon: Icons.bluetooth_searching,
    ),
  ];

  int _index = 0;
  int get index => _index;
  int get total => steps.length;
  OnboardingStep get current => steps[_index];
  bool get isLast => _index == steps.length - 1;

  void next() {
    if (_index < steps.length - 1) {
      _index++;
      notifyListeners();
    }
  }
}

// Static fn pointers — kept private so the View layer only sees OnboardingStep.
String _step1Title(AppLocalizations l10n) => l10n.onboardingStep1Title;
String _step1Hint(AppLocalizations l10n) => l10n.onboardingStep1Hint;
String _step2Title(AppLocalizations l10n) => l10n.onboardingStep2Title;
String _step2Hint(AppLocalizations l10n) => l10n.onboardingStep2Hint;
