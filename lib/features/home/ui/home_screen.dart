import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../shared/utils/l10n_extension.dart';
import '../../../shared/widgets/language_toggle.dart';
import '../../controller/ui/widgets/joystick_icon.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.appTitle),
        actions: const [LanguageToggle()],
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(l10n.homeReady),
            const SizedBox(height: 32),
            Semantics(
              button: true,
              label: l10n.controllerTitle,
              child: InkResponse(
                onTap: () => context.push('/controller'),
                radius: 80,
                child: const Padding(
                  padding: EdgeInsets.all(12),
                  child: JoystickIcon(size: 120),
                ),
              ),
            ),
            const SizedBox(height: 16),
            Text(
              l10n.controllerTitle,
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 32),
            Semantics(
              button: true,
              label: l10n.blocksTitle,
              child: InkResponse(
                onTap: () => context.push('/blocks'),
                radius: 80,
                child: const Padding(
                  padding: EdgeInsets.all(12),
                  child: Icon(Icons.extension, size: 96),
                ),
              ),
            ),
            const SizedBox(height: 16),
            Text(
              l10n.blocksTitle,
              style: Theme.of(context).textTheme.titleMedium,
            ),
          ],
        ),
      ),
    );
  }
}
