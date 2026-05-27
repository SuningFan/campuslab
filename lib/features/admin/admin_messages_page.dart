import 'package:campuslab/app/theme.dart';
import 'package:campuslab/data/mock_data.dart';
import 'package:campuslab/widgets/common.dart';
import 'package:flutter/material.dart';

enum AdminMessageFilter {
  all('全部'),
  alert('预警'),
  feedback('反馈'),
  audit('审计');

  const AdminMessageFilter(this.label);

  final String label;
}

class AdminMessagesPage extends StatefulWidget {
  const AdminMessagesPage({super.key, required this.onAction});

  final ValueChanged<String> onAction;

  @override
  State<AdminMessagesPage> createState() => _AdminMessagesPageState();
}

class _AdminMessagesPageState extends State<AdminMessagesPage> {
  AdminMessageFilter _filter = AdminMessageFilter.all;
  final Set<String> _readIds = {
    for (final message in adminMessages)
      if (!message.unread) message.id,
  };

  List<AdminMessage> get _visibleMessages {
    return adminMessages.where((message) {
      return switch (_filter) {
        AdminMessageFilter.all => true,
        AdminMessageFilter.alert => message.type == AdminMessageType.alert,
        AdminMessageFilter.feedback =>
          message.type == AdminMessageType.feedback,
        AdminMessageFilter.audit => message.type == AdminMessageType.audit,
      };
    }).toList();
  }

  void _openMessage(AdminMessage message) {
    setState(() => _readIds.add(message.id));
    pushPage(
      context,
      AdminMessageDetailPage(message: message, onAction: widget.onAction),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          BackHeader(
            title: '管理员消息',
            trailing: TextButton(
              onPressed: () {
                setState(() {
                  _readIds.addAll(adminMessages.map((message) => message.id));
                });
                showAppToast(context, '已全部标记为已读');
              },
              child: const Text('全部已读'),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 4, 20, 12),
            child: Row(
              children: AdminMessageFilter.values.map((filter) {
                final active = _filter == filter;
                return Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 3),
                    child: ChoiceChip(
                      label: Center(child: Text(filter.label)),
                      selected: active,
                      showCheckmark: false,
                      selectedColor: AppColors.primary,
                      backgroundColor: const Color(0xFFF1F5F9),
                      side: BorderSide.none,
                      labelStyle: TextStyle(
                        color: active ? Colors.white : AppColors.ink3,
                        fontSize: 12,
                        fontWeight: FontWeight.w800,
                      ),
                      onSelected: (_) => setState(() => _filter = filter),
                    ),
                  ),
                );
              }).toList(),
            ),
          ),
          Expanded(
            child: ListView.separated(
              padding: const EdgeInsets.fromLTRB(20, 4, 20, 24),
              itemCount: _visibleMessages.length,
              separatorBuilder: (_, _) => const SizedBox(height: 12),
              itemBuilder: (context, index) {
                final message = _visibleMessages[index];
                return _AdminMessageCard(
                  message: message,
                  unread: !_readIds.contains(message.id),
                  onTap: () => _openMessage(message),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class AdminMessageDetailPage extends StatelessWidget {
  const AdminMessageDetailPage({
    super.key,
    required this.message,
    required this.onAction,
  });

  final AdminMessage message;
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

class _AdminMessageCard extends StatelessWidget {
  const _AdminMessageCard({
    required this.message,
    required this.unread,
    required this.onTap,
  });

  final AdminMessage message;
  final bool unread;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final tone = _tone(message.type);
    return SoftCard(
      onTap: onTap,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 42,
            height: 42,
            decoration: BoxDecoration(
              color: tone.$2,
              borderRadius: BorderRadius.circular(13),
            ),
            child: Icon(message.icon, color: tone.$1, size: 23),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        message.title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          color: unread ? AppColors.ink1 : AppColors.ink2,
                          fontSize: 14,
                          fontWeight: unread
                              ? FontWeight.w800
                              : FontWeight.w600,
                        ),
                      ),
                    ),
                    if (unread)
                      const CircleAvatar(
                        radius: 4,
                        backgroundColor: AppColors.danger,
                      ),
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                  message.body,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: AppColors.ink3,
                    fontSize: 12,
                    height: 1.35,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  '${_typeLabel(message.type)} · ${message.time}',
                  style: TextStyle(
                    color: tone.$1,
                    fontSize: 10,
                    fontWeight: FontWeight.w800,
                  ),
                ),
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

(Color, Color) _tone(AdminMessageType type) {
  return switch (type) {
    AdminMessageType.alert => (AppColors.danger, AppColors.dangerBg),
    AdminMessageType.feedback => (AppColors.primary, AppColors.primarySoft),
    AdminMessageType.audit => (AppColors.warning, AppColors.warningBg),
  };
}

String _typeLabel(AdminMessageType type) {
  return switch (type) {
    AdminMessageType.alert => '异常预警',
    AdminMessageType.feedback => '反馈工单',
    AdminMessageType.audit => '审计日志',
  };
}
