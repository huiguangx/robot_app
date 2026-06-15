import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../shared/theme/cool_theme.dart';
import '../../../shared/utils/l10n_extension.dart';
import '../../../shared/utils/theme_extension.dart';
import 'widgets/home_action_shape.dart';
import 'widgets/home_avatar_panel.dart';
import 'widgets/home_message_button.dart';
import 'widgets/home_robot_chip.dart';
import 'widgets/home_status_rail.dart';

/// 首页对应 Figma 109-4653。版式：
/// - 顶部：左 robot chip + 右 message 圆按钮
/// - 左侧浮动状态栏（信号 / 蓝牙 / 闪电 / 电量）
/// - 中央白色"虚拟形象"卡片，叠 Hi 气泡 + 成长陪伴 pill
/// - 下方两个手绘形状按钮 → /controller, /blocks
/// - 最底"更多功能敬请期待"
///
/// 数据先全是 mock：电量 66 / 信号满 / 蓝牙开。等 transport 层重构完了再绑 VM。
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return CoolThemeScope(child: Builder(builder: _buildBody));
  }

  Widget _buildBody(BuildContext context) {
    final l10n = context.l10n;
    final colors = context.colors;
    final t = context.textTheme;

    return Scaffold(
      backgroundColor: colors.cream,
      body: SafeArea(
        bottom: false,
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 120),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                children: [
                  Expanded(child: HomeRobotChip(name: l10n.homeRobotName)),
                  const SizedBox(width: 12),
                  HomeMessageButton(semanticLabel: l10n.homeMessages),
                ],
              ),
              const SizedBox(height: 6),
              Padding(
                padding: const EdgeInsets.only(left: 64),
                child: Text(
                  l10n.homeRobotEndurance(87),
                  style: t.labelMedium?.copyWith(
                    color: colors.textMuted,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              const SizedBox(height: 12),
              // 中央 avatar + 左侧 rail。Stack 让 rail 浮起，不占主轴宽度。
              Stack(
                clipBehavior: Clip.none,
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 36),
                    child: HomeAvatarPanel(
                      placeholderText: l10n.homeAvatarPlaceholder,
                      greetingText: l10n.homeAvatarGreeting,
                      companionText: l10n.homeGrowthCompanion,
                    ),
                  ),
                  const Positioned(
                    left: 0,
                    top: 24,
                    bottom: 60,
                    child: Center(
                      child: HomeStatusRail(batteryPercent: 66),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24),
              Row(
                children: [
                  Expanded(
                    child: HomeActionShape(
                      kind: HomeShapeKind.triangle,
                      label: l10n.homeRemoteGuard,
                      onTap: () => context.push('/controller'),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: HomeActionShape(
                      kind: HomeShapeKind.cloud,
                      label: l10n.homeMotionControl,
                      onTap: () => context.push('/blocks'),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Center(
                child: Text(
                  l10n.homeMoreComing,
                  style: t.bodyMedium?.copyWith(
                    color: colors.textMuted.withValues(alpha: 0.7),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
