import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';

import 'package:my_app/app.dart';
import 'package:my_app/features/controller/ui/controller_screen.dart';
import 'package:my_app/features/controller/ui/widgets/action_button_cluster.dart';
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
    await tester.pumpAndSettle();

    expect(find.textContaining(RegExp('Login|登录')), findsWidgets);
  });

  testWidgets('ControllerScreen renders joystick + action cluster', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: const ControllerScreen(),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.byType(JoystickPad), findsOneWidget);
    expect(find.byType(ActionButtonCluster), findsOneWidget);
  });
}
