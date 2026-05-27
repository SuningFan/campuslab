import 'package:campuslab/app/theme.dart';
import 'package:campuslab/data/mock_data.dart';
import 'package:campuslab/widgets/common.dart';
import 'package:flutter/material.dart';

enum TeacherMessageFilter {
  all('全部'),
  booking('预约'),
  violation('违约'),
  system('系统');

  const TeacherMessageFilter(this.label);

  final String label;
}

class TeacherMessagesPage extends StatefulWidget {
  const TeacherMessagesPage({super.key, required this.onAction});

  final ValueChanged<String> onAction;

  @override
  State<TeacherMessagesPage> createState() => _TeacherMessagesPageState();
}

class _TeacherMessagesPageState extends State<TeacherMessagesPage> {
  TeacherMessageFilter _filter = TeacherMessageFilter.all;
  final Set<String> _readIds = {
    for (final message in teacherMessages)
      if (!message.unread) message.id,
  };

  List<TeacherMessage> get _visibleMessages {
    return teacherMessages.where((message) {
      return switch (_filter) {
        TeacherMessageFilter.all => true,
        TeacherMessageFilter.booking =>
          message.type == TeacherMessageType.booking,
        TeacherMessageFilter.violation =>
          message.type == TeacherMessageType.violation,
        TeacherMessageFilter.system =>
          message.type == TeacherMessageType.system,
      };
    }).toList();
  }

  void _openMessage(TeacherMessage message) {
    setState(() => _readIds.add(message.id));
    pushPage(
      context,
      TeacherMessageDetailPage(message: message, onAction: widget.onAction),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          BackHeader(
            title: '教师消息',
            trailing: TextButton(
              onPressed: () {
                setState(() {
                  _readIds.addAll(teacherMessages.map((message) => message.id));
                });
                showAppToast(context, '已全部标记为已读');
              },
              child: const Text('全部已读'),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 4, 20, 12),
            child: Row(
              children: TeacherMessageFilter.values.map((filter) {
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
            child: _visibleMessages.isEmpty
                ? const Center(
                    child: Text(
                      '暂无消息',
                      style: TextStyle(color: AppColors.ink3),
                    ),
                  )
                : ListView.separated(
                    padding: const EdgeInsets.fromLTRB(20, 4, 20, 24),
                    itemCount: _visibleMessages.length,
                    separatorBuilder: (_, _) => const SizedBox(height: 12),
                    itemBuilder: (context, index) {
                      final message = _visibleMessages[index];
                      return _TeacherMessageCard(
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

class TeacherMessageDetailPage extends StatelessWidget {
  const TeacherMessageDetailPage({
    super.key,
    required this.message,
    required this.onAction,
  });

  final TeacherMessage message;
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
                      return _MessageMetaRow(label: item.$1, value: item.$2);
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

class _TeacherMessageCard extends StatelessWidget {
  const _TeacherMessageCard({
    required this.message,
    required this.unread,
    required this.onTap,
  });

  final TeacherMessage message;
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
                Row(
                  children: [
                    Text(
                      _typeLabel(message.type),
                      style: TextStyle(
                        color: tone.$1,
                        fontSize: 10,
                        fontWeight: FontWeight.w800,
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
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _MessageMetaRow extends StatelessWidget {
  const _MessageMetaRow({required this.label, required this.value});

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

(Color, Color) _tone(TeacherMessageType type) {
  return switch (type) {
    TeacherMessageType.booking => (AppColors.primary, AppColors.primarySoft),
    TeacherMessageType.violation => (AppColors.danger, AppColors.dangerBg),
    TeacherMessageType.system => (AppColors.warning, AppColors.warningBg),
  };
}

String _typeLabel(TeacherMessageType type) {
  return switch (type) {
    TeacherMessageType.booking => '预约通知',
    TeacherMessageType.violation => '违约提醒',
    TeacherMessageType.system => '系统通知',
  };
}
