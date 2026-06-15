import 'package:flutter/material.dart';

import '../../../../shared/utils/theme_extension.dart';

/// 右上角白色圆形 + 对话气泡 icon。
class HomeMessageButton extends StatelessWidget {
  const HomeMessageButton({super.key, required this.semanticLabel, this.onTap});

  final String semanticLabel;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Semantics(
      button: true,
      label: semanticLabel,
      child: Material(
        color: colors.cream,
        shape: const CircleBorder(),
        elevation: 0,
        child: InkWell(
          customBorder: const CircleBorder(),
          onTap: onTap,
          child: SizedBox(
            width: 56,
            height: 56,
            child: Icon(
              Icons.chat_bubble_rounded,
              color: colors.textStrong,
              size: 24,
            ),
          ),
        ),
      ),
    );
  }
}
