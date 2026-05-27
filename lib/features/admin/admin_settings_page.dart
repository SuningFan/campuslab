import 'package:campuslab/app/theme.dart';
import 'package:campuslab/widgets/common.dart';
import 'package:flutter/material.dart';

class AdminSettingsPage extends StatelessWidget {
  const AdminSettingsPage({super.key, required this.onLogout});

  final VoidCallback onLogout;

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 18, 20, 24),
      children: [
        const SoftCard(
          child: Row(
            children: [
              CircleAvatar(
                radius: 24,
                backgroundColor: AppColors.primarySoft,
                child: Icon(
                  Icons.admin_panel_settings_rounded,
                  color: AppColors.primary,
                ),
              ),
              SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'admin@campus',
                      style: TextStyle(
                        color: AppColors.ink1,
                        fontSize: 16,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    SizedBox(height: 4),
                    Text(
                      '系统管理员 · 实验中心',
                      style: TextStyle(color: AppColors.ink3, fontSize: 12),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        SoftCard(
          padding: EdgeInsets.zero,
          child: Column(
            children: [
              _SettingItem(
                icon: Icons.security_rounded,
                title: '安全策略',
                subtitle: '登录审计、权限与二次验证',
                onTap: () => showAppToast(context, '安全策略已打开'),
              ),
              const Divider(height: 1, color: Color(0xFFF1F5F9)),
              _SettingItem(
                icon: Icons.notifications_active_rounded,
                title: '通知配置',
                subtitle: '短信、站内信和推送模板',
                onTap: () => showAppToast(context, '通知配置已打开'),
              ),
              const Divider(height: 1, color: Color(0xFFF1F5F9)),
              _SettingItem(
                icon: Icons.backup_rounded,
                title: '数据备份',
                subtitle: '最近备份：今天 03:00',
                onTap: () => showAppToast(context, '备份任务已启动'),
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
            label: const Text('退出管理端'),
          ),
        ),
      ],
    );
  }
}

class _SettingItem extends StatelessWidget {
  const _SettingItem({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        child: Row(
          children: [
            Icon(icon, color: AppColors.primary),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      color: AppColors.ink1,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 3),
                  Text(
                    subtitle,
                    style: const TextStyle(color: AppColors.ink3, fontSize: 11),
                  ),
                ],
              ),
            ),
            const Icon(Icons.chevron_right_rounded, color: AppColors.ink4),
          ],
        ),
      ),
    );
  }
}
