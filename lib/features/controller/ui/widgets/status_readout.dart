import 'package:flutter/material.dart';

/// 顶栏右侧的状态行：延迟 / 网络 / 电量。
///
/// 对应 Figma Group 3613。无背景，只有图标 + 文字。
class StatusReadout extends StatelessWidget {
  const StatusReadout({
    super.key,
    required this.latency,
    required this.network,
    required this.battery,
  });

  /// 已经格式化好的延迟字符串，比如 "延迟:188ms"。
  final String latency;
  final String network;
  final String battery;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        _Item(icon: Icons.network_check_rounded, text: latency),
        const SizedBox(width: 18),
        _Item(icon: Icons.signal_cellular_alt_rounded, text: network),
        const SizedBox(width: 18),
        _Item(icon: Icons.battery_full_rounded, text: battery),
      ],
    );
  }
}

class _Item extends StatelessWidget {
  const _Item({required this.icon, required this.text});

  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 16, color: Colors.white.withValues(alpha: 0.95)),
        const SizedBox(width: 5),
        Text(
          text,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 14,
            fontWeight: FontWeight.w500,
            letterSpacing: 0.3,
          ),
        ),
      ],
    );
  }
}
