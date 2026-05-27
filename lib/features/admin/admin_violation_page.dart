import 'package:campuslab/app/theme.dart';
import 'package:campuslab/widgets/common.dart';
import 'package:flutter/material.dart';

class AdminViolationPage extends StatefulWidget {
  const AdminViolationPage({super.key});

  @override
  State<AdminViolationPage> createState() => _AdminViolationPageState();
}

class _AdminViolationPageState extends State<AdminViolationPage> {
  double _timeoutMinutes = 15;
  double _monthlyLimit = 3;
  double _banDays = 7;
  bool _autoCancel = true;
  bool _smsNotify = true;
  bool _allowAppeal = true;

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 18, 20, 24),
      children: [
        SoftCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SectionHeader(title: '违约规则'),
              const SizedBox(height: 12),
              _RuleSlider(
                label: '超时签到分钟数',
                value: _timeoutMinutes,
                min: 5,
                max: 30,
                unit: '分钟',
                onChanged: (value) => setState(() => _timeoutMinutes = value),
              ),
              _RuleSlider(
                label: '月度违约上限',
                value: _monthlyLimit,
                min: 1,
                max: 6,
                unit: '次',
                onChanged: (value) => setState(() => _monthlyLimit = value),
              ),
              _RuleSlider(
                label: '封禁天数',
                value: _banDays,
                min: 1,
                max: 30,
                unit: '天',
                onChanged: (value) => setState(() => _banDays = value),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        SoftCard(
          padding: EdgeInsets.zero,
          child: Column(
            children: [
              _RuleSwitch(
                title: '自动取消',
                subtitle: '超时未签到自动取消预约',
                value: _autoCancel,
                onChanged: (value) => setState(() => _autoCancel = value),
              ),
              const Divider(height: 1, color: Color(0xFFF1F5F9)),
              _RuleSwitch(
                title: '短信通知',
                subtitle: '同步发送短信提醒',
                value: _smsNotify,
                onChanged: (value) => setState(() => _smsNotify = value),
              ),
              const Divider(height: 1, color: Color(0xFFF1F5F9)),
              _RuleSwitch(
                title: '允许申诉',
                subtitle: '学生可提交违约申诉',
                value: _allowAppeal,
                onChanged: (value) => setState(() => _allowAppeal = value),
              ),
            ],
          ),
        ),
        const SizedBox(height: 18),
        PrimaryButton(
          label: '保存配置',
          onPressed: () => showAppToast(context, '违约配置已保存'),
        ),
      ],
    );
  }
}

class _RuleSlider extends StatelessWidget {
  const _RuleSlider({
    required this.label,
    required this.value,
    required this.min,
    required this.max,
    required this.unit,
    required this.onChanged,
  });

  final String label;
  final double value;
  final double min;
  final double max;
  final String unit;
  final ValueChanged<double> onChanged;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  label,
                  style: const TextStyle(
                    color: AppColors.ink2,
                    fontSize: 13,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
              Text(
                '${value.round()}$unit',
                style: const TextStyle(
                  color: AppColors.primary,
                  fontSize: 13,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ],
          ),
          Slider(
            value: value,
            min: min,
            max: max,
            divisions: (max - min).round(),
            activeColor: AppColors.primary,
            onChanged: onChanged,
          ),
        ],
      ),
    );
  }
}

class _RuleSwitch extends StatelessWidget {
  const _RuleSwitch({
    required this.title,
    required this.subtitle,
    required this.value,
    required this.onChanged,
  });

  final String title;
  final String subtitle;
  final bool value;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      child: Row(
        children: [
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
                const SizedBox(height: 3),
                Text(
                  subtitle,
                  style: const TextStyle(color: AppColors.ink3, fontSize: 11),
                ),
              ],
            ),
          ),
          Switch(
            value: value,
            activeThumbColor: AppColors.primary,
            onChanged: onChanged,
          ),
        ],
      ),
    );
  }
}
