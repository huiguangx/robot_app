import 'package:flutter/material.dart';

class LocaleController extends ChangeNotifier {
  Locale? _locale;

  Locale? get locale => _locale;

  void setLocale(Locale? value) {
    if (_locale == value) return;
    _locale = value;
    notifyListeners();
  }

  void toggle(List<Locale> supported) {
    if (supported.isEmpty) return;
    final current = _locale ?? supported.first;
    final index = supported.indexWhere(
      (l) => l.languageCode == current.languageCode,
    );
    final next = supported[(index + 1) % supported.length];
    setLocale(next);
  }
}
