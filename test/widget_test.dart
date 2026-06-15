import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';

import 'package:my_app/app.dart';
import 'package:my_app/features/controller/ui/controller_screen.dart';
import 'package:my_app/features/controller/ui/widgets/direction_pad.dart';
import 'package:my_app/features/controller/ui/widgets/joystick_pad.dart';
import 'package:my_app/l10n/app_localizations.dart';
import 'package:my_app/shared/locale/locale_controller.dart';

void main() {
  testWidgets('App renders login screen', (WidgetTester tester) async {
    await tester.pumpWidget(
      ChangeNotifierProvider(
        create: (_) => LocaleController(),
        child: const MyApp(),
      ),
    );
    // 不能用 pumpAndSettle — 登录页有持续动画。
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 100));

    expect(find.textContaining(RegExp('Login|登录')), findsWidgets);
  });

  testWidgets('ControllerScreen renders joystick + d-pad', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: const ControllerScreen(),
      ),
    );
    // _MockVideoFeed 是无限循环动画，pumpAndSettle 会超时。
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 100));

    expect(find.byType(JoystickPad), findsOneWidget);
    expect(find.byType(DirectionPad), findsOneWidget);
  });
}
