import 'package:campuslab/app/theme.dart';
import 'package:campuslab/data/mock_data.dart';
import 'package:campuslab/widgets/common.dart';
import 'package:flutter/material.dart';

class MessageDetailPage extends StatelessWidget {
  const MessageDetailPage({
    super.key,
    required this.message,
    required this.onAction,
  });

  final StudentMessage message;
  final ValueChanged<String> onAction;

  @override
  Widget build(BuildContext context) {
    final tone = _tone(message.type);
    return Scaffold(
      body: Column(
        children: [
          const BackHeader(title: '消息详情'),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
              children: [
                SoftCard(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 5,
                            ),
                            decoration: BoxDecoration(
                              color: tone.$2,
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(message.icon, color: tone.$1, size: 14),
                                const SizedBox(width: 4),
                                Text(
                                  _typeLabel(message.type),
                                  style: TextStyle(
                                    color: tone.$1,
                                    fontSize: 10,
                                    fontWeight: FontWeight.w800,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(width: 8),
                          Text(
                            message.time,
                            style: const TextStyle(
                              color: AppColors.ink4,
                              fontSize: 10,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 14),
                      Text(
                        message.title,
                        style: const TextStyle(
                          color: AppColors.ink1,
                          fontSize: 20,
                          height: 1.3,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const SizedBox(height: 12),
                      Text(
                        message.body,
                        style: const TextStyle(
                          color: AppColors.ink2,
                          fontSize: 14,
                          height: 1.65,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 14),
                SoftCard(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 4,
                  ),
                  child: Column(
                    children: message.meta.map((item) {
                      return _MetaRow(label: item.$1, value: item.$2);
                    }).toList(),
                  ),
                ),
                if (message.actionLabel != null &&
                    message.actionKey != null) ...[
                  const SizedBox(height: 22),
                  PrimaryButton(
                    label: message.actionLabel!,
                    onPressed: () => onAction(message.actionKey!),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _MetaRow extends StatelessWidget {
  const _MetaRow({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 11),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: const TextStyle(color: AppColors.ink4, fontSize: 12),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Text(
              value,
              textAlign: TextAlign.right,
              style: const TextStyle(
                color: AppColors.ink1,
                fontSize: 12,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

(Color, Color) _tone(MessageType type) {
  return switch (type) {
    MessageType.review => (AppColors.primary, AppColors.primarySoft),
    MessageType.signin => (AppColors.warning, AppColors.warningBg),
    MessageType.system => (AppColors.success, AppColors.successBg),
  };
}

String _typeLabel(MessageType type) {
  return switch (type) {
    MessageType.review => '审核通知',
    MessageType.signin => '签到提醒',
    MessageType.system => '系统通知',
  };
}
