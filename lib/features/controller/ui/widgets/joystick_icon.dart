import 'package:flutter/material.dart';

import 'joystick_pad.dart';

/// Static, non-interactive joystick visual for the home tile.
class JoystickIcon extends StatelessWidget {
  const JoystickIcon({super.key, this.size = 96});

  final double size;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final stickSize = size * 0.36;
    return SizedBox(
      width: size,
      height: size,
      child: Stack(
        alignment: Alignment.center,
        children: [
          SizedBox(
            width: size,
            height: size,
            child: CustomPaint(
              painter: JoystickBasePainter(active: null, isDark: isDark),
            ),
          ),
          SizedBox(
            width: stickSize,
            height: stickSize,
            child: CustomPaint(
              painter: JoystickStickPainter(isDark: isDark),
            ),
          ),
        ],
      ),
    );
  }
}
