import 'package:flutter/material.dart';

import '../../../../shared/utils/theme_extension.dart';
import '../../../../shared/widgets/mascot_cat_glyph.dart';

/// "Jona的机器人 >" 顶部胶囊。点击预留切换机器人入口（暂未接入）。
class HomeRobotChip extends StatelessWidget {
  const HomeRobotChip({super.key, required this.name, this.onTap});

  final String name;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final t = context.textTheme;
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(36),
        child: Ink(
          decoration: BoxDecoration(
            color: colors.textStrong,
            borderRadius: BorderRadius.circular(36),
          ),
          padding: const EdgeInsets.fromLTRB(6, 6, 18, 6),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const SizedBox(
                width: 44,
                height: 44,
                child: MascotCatGlyph(size: 44),
              ),
              const SizedBox(width: 10),
              Flexible(
                child: Text(
                  name,
                  style: t.titleMedium?.copyWith(
                    color: colors.cream,
                    fontWeight: FontWeight.w800,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              const SizedBox(width: 6),
              Icon(Icons.chevron_right_rounded,
                  color: colors.cream, size: 22),
            ],
          ),
        ),
      ),
    );
  }
}
