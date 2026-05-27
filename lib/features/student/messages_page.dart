import 'package:campuslab/app/theme.dart';
import 'package:campuslab/data/mock_data.dart';
import 'package:campuslab/features/student/message_detail_page.dart';
import 'package:campuslab/widgets/common.dart';
import 'package:flutter/material.dart';

enum MessageFilter {
  all('全部'),
  review('审核'),
  signin('签到'),
  system('系统');

  const MessageFilter(this.label);

  final String label;
}

class MessagesPage extends StatefulWidget {
  const MessagesPage({super.key, required this.onAction});

  final ValueChanged<String> onAction;

  @override
  State<MessagesPage> createState() => _MessagesPageState();
}

class _MessagesPageState extends State<MessagesPage> {
  MessageFilter _filter = MessageFilter.all;
  final Set<String> _readIds = {
    for (final message in studentMessages)
      if (!message.unread) message.id,
  };

  List<StudentMessage> get _visibleMessages {
    return studentMessages.where((message) {
      return switch (_filter) {
        MessageFilter.all => true,
        MessageFilter.review => message.type == MessageType.review,
        MessageFilter.signin => message.type == MessageType.signin,
        MessageFilter.system => message.type == MessageType.system,
      };
    }).toList();
  }

  void _openMessage(StudentMessage message) {
    setState(() => _readIds.add(message.id));
    pushPage(
      context,
      MessageDetailPage(message: message, onAction: widget.onAction),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          BackHeader(
            title: '消息通知',
            trailing: TextButton(
              onPressed: () {
                setState(() {
                  _readIds.addAll(studentMessages.map((message) => message.id));
                });
                showTodoSnack(context, '已全部标记为已读');
              },
              child: const Text('全部已读'),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 4, 20, 12),
            child: _MessageTabs(
              selected: _filter,
              onSelected: (filter) => setState(() => _filter = filter),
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
                      return _MessageCard(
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

class _MessageTabs extends StatelessWidget {
  const _MessageTabs({required this.selected, required this.onSelected});

  final MessageFilter selected;
  final ValueChanged<MessageFilter> onSelected;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: MessageFilter.values.map((filter) {
        final active = selected == filter;
        return Expanded(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 3),
            child: ChoiceChip(
              label: Center(child: Text(filter.label)),
              selected: active,
              showCheckmark: false,
              onSelected: (_) => onSelected(filter),
              selectedColor: AppColors.primary,
              backgroundColor: const Color(0xFFF1F5F9),
              side: BorderSide.none,
              labelStyle: TextStyle(
                color: active ? Colors.white : AppColors.ink3,
                fontSize: 12,
                fontWeight: FontWeight.w800,
              ),
            ),
          ),
        );
      }).toList(),
    );
  }
}

class _MessageCard extends StatelessWidget {
  const _MessageCard({
    required this.message,
    required this.unread,
    required this.onTap,
  });

  final StudentMessage message;
  final bool unread;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final tone = _messageTone(message.type);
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
                  message.time,
                  style: const TextStyle(color: AppColors.ink4, fontSize: 10),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

(Color, Color) _messageTone(MessageType type) {
  return switch (type) {
    MessageType.review => (AppColors.primary, AppColors.primarySoft),
    MessageType.signin => (AppColors.warning, AppColors.warningBg),
    MessageType.system => (AppColors.success, AppColors.successBg),
  };
}
