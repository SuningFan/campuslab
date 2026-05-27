import 'package:campuslab/app/theme.dart';
import 'package:campuslab/widgets/common.dart';
import 'package:flutter/material.dart';

class AdminSettingsPage extends StatelessWidget {
  const AdminSettingsPage({super.key});

  void _openNotificationConfig(BuildContext context) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => const _NotificationConfigSheet(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 18, 20, 24),
      children: [
        const SectionHeader(title: '系统设置'),
        const SizedBox(height: 12),
        SoftCard(
          padding: EdgeInsets.zero,
          child: Column(
            children: [
              _SettingItem(
                icon: Icons.notifications_active_rounded,
                title: '通知配置',
                subtitle: '短信、站内信和推送模板',
                onTap: () => _openNotificationConfig(context),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        const SoftCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SectionHeader(title: '当前模板'),
              SizedBox(height: 12),
              _TemplatePreview(label: '短信', value: '预约审核结果将通过短信提醒学生'),
              _TemplatePreview(label: '站内信', value: '系统公告、审核结果、设备状态变更'),
              _TemplatePreview(label: '推送', value: '签到提醒、临时关闭和紧急维护'),
            ],
          ),
        ),
      ],
    );
  }
}

class _NotificationConfigSheet extends StatefulWidget {
  const _NotificationConfigSheet();

  @override
  State<_NotificationConfigSheet> createState() =>
      _NotificationConfigSheetState();
}

class _NotificationConfigSheetState extends State<_NotificationConfigSheet> {
  late final TextEditingController _smsController;
  late final TextEditingController _inboxController;
  late final TextEditingController _pushController;
  bool _smsEnabled = true;
  bool _inboxEnabled = true;
  bool _pushEnabled = true;

  @override
  void initState() {
    super.initState();
    _smsController = TextEditingController(text: '您的预约{lab}已{result}，请按时签到。');
    _inboxController = TextEditingController(
      text: '系统通知：{title}，请进入 App 查看详情。',
    );
    _pushController = TextEditingController(
      text: '{lab} 将于 {time} 开始使用，请提前到场。',
    );
  }

  @override
  void dispose() {
    _smsController.dispose();
    _inboxController.dispose();
    _pushController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: MediaQuery.viewInsetsOf(context).bottom),
      child: Container(
        padding: const EdgeInsets.fromLTRB(20, 18, 20, 24),
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
        ),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                '通知配置',
                style: TextStyle(
                  color: AppColors.ink1,
                  fontSize: 18,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 16),
              _TemplateEditor(
                title: '短信模板',
                enabled: _smsEnabled,
                controller: _smsController,
                onEnabledChanged: (value) =>
                    setState(() => _smsEnabled = value),
              ),
              _TemplateEditor(
                title: '站内信模板',
                enabled: _inboxEnabled,
                controller: _inboxController,
                onEnabledChanged: (value) =>
                    setState(() => _inboxEnabled = value),
              ),
              _TemplateEditor(
                title: '推送模板',
                enabled: _pushEnabled,
                controller: _pushController,
                onEnabledChanged: (value) =>
                    setState(() => _pushEnabled = value),
              ),
              const SizedBox(height: 8),
              PrimaryButton(
                label: '保存配置',
                onPressed: () {
                  showAppToast(context, '通知配置已保存');
                  Navigator.of(context).pop();
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _TemplateEditor extends StatelessWidget {
  const _TemplateEditor({
    required this.title,
    required this.enabled,
    required this.controller,
    required this.onEnabledChanged,
  });

  final String title;
  final bool enabled;
  final TextEditingController controller;
  final ValueChanged<bool> onEnabledChanged;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  title,
                  style: const TextStyle(
                    color: AppColors.ink1,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
              Switch(
                value: enabled,
                activeThumbColor: AppColors.primary,
                onChanged: onEnabledChanged,
              ),
            ],
          ),
          TextField(
            controller: controller,
            enabled: enabled,
            minLines: 2,
            maxLines: 3,
            decoration: const InputDecoration(hintText: '输入通知模板'),
          ),
        ],
      ),
    );
  }
}

class _TemplatePreview extends StatelessWidget {
  const _TemplatePreview({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 48,
            padding: const EdgeInsets.symmetric(vertical: 4),
            decoration: BoxDecoration(
              color: AppColors.primarySoft,
              borderRadius: BorderRadius.circular(8),
            ),
            alignment: Alignment.center,
            child: Text(
              label,
              style: const TextStyle(
                color: AppColors.primary,
                fontSize: 11,
                fontWeight: FontWeight.w800,
              ),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(
                color: AppColors.ink2,
                fontSize: 12,
                height: 1.4,
              ),
            ),
          ),
        ],
      ),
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
