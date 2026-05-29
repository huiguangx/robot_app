import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../../../shared/utils/l10n_extension.dart';
import '../../../shared/utils/theme_extension.dart';
import '../../../shared/widgets/language_toggle.dart';
import '../../../shared/widgets/mascot_avatar.dart';
import '../../../shared/widgets/mood_text_field.dart';
import '../../../shared/widgets/soft_button.dart';
import 'login_view_model.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => LoginViewModel(),
      child: const _LoginBody(),
    );
  }
}

class _LoginBody extends StatelessWidget {
  const _LoginBody();

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<LoginViewModel>();
    final l10n = context.l10n;
    final colors = context.colors;
    final t = context.textTheme;

    return Scaffold(
      body: SafeArea(
        child: Stack(
          children: [
            const Align(
              alignment: Alignment.topRight,
              child: Padding(
                padding: EdgeInsets.all(8),
                child: LanguageToggle(),
              ),
            ),
            SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(28, 24, 28, 32),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 16),
                  const Center(child: MascotAvatar(size: MascotSize.medium)),
                  const SizedBox(height: 24),
                  Text(l10n.loginTitle, style: t.displayMedium),
                  const SizedBox(height: 8),
                  Text(
                    l10n.loginSubtitle,
                    style: t.bodyLarge?.copyWith(color: colors.textMuted),
                  ),
                  const SizedBox(height: 32),
                  MoodTextField(
                    keyboardType: TextInputType.phone,
                    inputFormatters: [
                      FilteringTextInputFormatter.digitsOnly,
                      LengthLimitingTextInputFormatter(11),
                    ],
                    hint: l10n.phoneHint,
                    icon: Icons.phone_iphone_rounded,
                    onChanged: vm.setPhone,
                  ),
                  const SizedBox(height: 14),
                  Row(
                    children: [
                      Expanded(
                        child: MoodTextField(
                          keyboardType: TextInputType.number,
                          inputFormatters: [
                            FilteringTextInputFormatter.digitsOnly,
                            LengthLimitingTextInputFormatter(6),
                          ],
                          hint: l10n.codeHint,
                          icon: Icons.lock_outline_rounded,
                          onChanged: vm.setCode,
                        ),
                      ),
                      const SizedBox(width: 12),
                      SizedBox(
                        width: 124,
                        child: SoftButton(
                          tone: SoftButtonTone.ghost,
                          label: vm.countdown > 0
                              ? l10n.codeCountdown(vm.countdown)
                              : l10n.sendCode,
                          onPressed: vm.canSendCode ? vm.sendCode : null,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 32),
                  SoftButton(
                    label: l10n.loginButton,
                    onPressed: vm.canLogin
                        ? () {
                            if (vm.login()) context.go('/onboarding');
                          }
                        : null,
                  ),
                  const SizedBox(height: 12),
                  Center(
                    child: TextButton(
                      onPressed: () => context.go('/onboarding'),
                      child: Text(l10n.skipLogin),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
