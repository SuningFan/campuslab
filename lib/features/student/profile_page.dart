import 'package:campuslab/app/role.dart';
import 'package:campuslab/app/theme.dart';
import 'package:campuslab/widgets/common.dart';
import 'package:flutter/material.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({
    super.key,
    required this.role,
    required this.onLogout,
    required this.onOpenMessages,
    required this.onOpenViolation,
  });

  final UserRole role;
  final VoidCallback onLogout;
  final VoidCallback onOpenMessages;
  final VoidCallback onOpenViolation;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 24, 20, 28),
        children: [
          const Text(
            '我的',
            style: TextStyle(
              color: AppColors.ink1,
              fontSize: 20,
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 16),
          SoftCard(
            child: Row(
              children: [
                Container(
                  width: 58,
                  height: 58,
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [AppColors.primary, Color(0xFF60A5FA)],
                    ),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  alignment: Alignment.center,
                  child: const Text(
                    '张',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 24,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        '张三',
                        style: TextStyle(
                          color: AppColors.ink1,
                          fontSize: 18,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        '${role.label} · 信息学院 · 20240089',
                        style: const TextStyle(
                          color: AppColors.ink3,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ),
                const Icon(Icons.chevron_right_rounded, color: AppColors.ink4),
              ],
            ),
          ),
          const SizedBox(height: 16),
          const Row(
            children: [
              Expanded(
                child: _StatCard(label: '本月预约', value: '8'),
              ),
              SizedBox(width: 10),
              Expanded(
                child: _StatCard(label: '已完成', value: '12'),
              ),
              SizedBox(width: 10),
              Expanded(
                child: _StatCard(label: '违约', value: '2', danger: true),
              ),
            ],
          ),
          const SizedBox(height: 22),
          const SectionHeader(title: '常用功能'),
          const SizedBox(height: 12),
          SoftCard(
            padding: EdgeInsets.zero,
            child: Column(
              children: [
                _ProfileMenuItem(
                  icon: Icons.notifications_none_rounded,
                  title: '消息通知',
                  subtitle: '审核结果、签到提醒和系统公告',
                  badge: '3',
                  onTap: onOpenMessages,
                ),
                const _MenuDivider(),
                _ProfileMenuItem(
                  icon: Icons.error_outline_rounded,
                  title: '违约查询',
                  subtitle: '查看本月违约与历史记录',
                  onTap: onOpenViolation,
                ),
                const _MenuDivider(),
                _ProfileMenuItem(
                  icon: Icons.rate_review_outlined,
                  title: '我的反馈',
                  subtitle: '实验室使用评价和设备报修',
                  onTap: () => showTodoSnack(context, '反馈记录后续实现'),
                ),
                const _MenuDivider(),
                _ProfileMenuItem(
                  icon: Icons.settings_outlined,
                  title: '设置',
                  subtitle: '账号、安全和通知偏好',
                  onTap: () => showTodoSnack(context, '设置页面后续实现'),
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),
          SoftCard(
            padding: EdgeInsets.zero,
            child: Column(
              children: [
                _ProfileMenuItem(
                  icon: Icons.school_outlined,
                  title: '进入教师端',
                  subtitle: '切换到教师审核工作台',
                  onTap: () => showTodoSnack(context, '教师端后续实现'),
                ),
                const _MenuDivider(),
                _ProfileMenuItem(
                  icon: Icons.admin_panel_settings_outlined,
                  title: '进入管理端',
                  subtitle: '切换到管理中心',
                  onTap: () => showTodoSnack(context, '管理端后续实现'),
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),
          SizedBox(
            height: 48,
            child: TextButton.icon(
              onPressed: onLogout,
              style: TextButton.styleFrom(
                backgroundColor: const Color(0xFFFEF2F2),
                foregroundColor: AppColors.danger,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                textStyle: const TextStyle(fontWeight: FontWeight.w800),
              ),
              icon: const Icon(Icons.logout_rounded),
              label: const Text('退出登录'),
            ),
          ),
        ],
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  const _StatCard({
    required this.label,
    required this.value,
    this.danger = false,
  });

  final String label;
  final String value;
  final bool danger;

  @override
  Widget build(BuildContext context) {
    return SoftCard(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
      child: Column(
        children: [
          Text(
            value,
            style: TextStyle(
              color: danger ? AppColors.danger : AppColors.ink1,
              fontSize: 22,
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 3),
          Text(
            label,
            style: const TextStyle(color: AppColors.ink3, fontSize: 11),
          ),
        ],
      ),
    );
  }
}

class _ProfileMenuItem extends StatelessWidget {
  const _ProfileMenuItem({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
    this.badge,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;
  final String? badge;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        child: Row(
          children: [
            Container(
              width: 38,
              height: 38,
              decoration: BoxDecoration(
                color: AppColors.primarySoft,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(icon, color: AppColors.primary, size: 22),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      color: AppColors.ink1,
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    subtitle,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(color: AppColors.ink3, fontSize: 11),
                  ),
                ],
              ),
            ),
            if (badge != null)
              Container(
                height: 20,
                constraints: const BoxConstraints(minWidth: 20),
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: AppColors.danger,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  badge!,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 10,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              )
            else
              const Icon(Icons.chevron_right_rounded, color: AppColors.ink4),
          ],
        ),
      ),
    );
  }
}

class _MenuDivider extends StatelessWidget {
  const _MenuDivider();

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.only(left: 66),
      child: Divider(height: 1, color: Color(0xFFF1F5F9)),
    );
  }
}
