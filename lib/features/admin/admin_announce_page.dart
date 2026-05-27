import 'package:campuslab/app/theme.dart';
import 'package:campuslab/widgets/common.dart';
import 'package:flutter/material.dart';

class AdminAnnouncePage extends StatefulWidget {
  const AdminAnnouncePage({super.key});

  @override
  State<AdminAnnouncePage> createState() => _AdminAnnouncePageState();
}

class _AdminAnnouncePageState extends State<AdminAnnouncePage> {
  final _title = TextEditingController(text: '新学期实验室开放时间调整公告');
  final _body = TextEditingController(
    text: '自 2026 年 6 月 1 日起，实验室开放时间调整为工作日 08:00-22:00，周末及法定节假日 09:00-18:00。',
  );
  bool _pinTop = true;
  bool _notifyAll = true;

  @override
  void dispose() {
    _title.dispose();
    _body.dispose();
    super.dispose();
  }

  void _publish() {
    showAppToast(context, '公告已发布');
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          const BackHeader(title: '发布公告'),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
              children: [
                TextField(
                  controller: _title,
                  decoration: const InputDecoration(
                    labelText: '公告标题',
                    prefixIcon: Icon(Icons.title_rounded),
                  ),
                ),
                const SizedBox(height: 14),
                TextField(
                  controller: _body,
                  minLines: 7,
                  maxLines: 10,
                  decoration: const InputDecoration(labelText: '公告正文'),
                ),
                const SizedBox(height: 16),
                SoftCard(
                  padding: EdgeInsets.zero,
                  child: Column(
                    children: [
                      SwitchListTile(
                        value: _pinTop,
                        onChanged: (value) => setState(() => _pinTop = value),
                        title: const Text('首页置顶'),
                        subtitle: const Text('发布后展示在首页公告 Banner'),
                        activeThumbColor: AppColors.primary,
                      ),
                      const Divider(height: 1, color: Color(0xFFF1F5F9)),
                      SwitchListTile(
                        value: _notifyAll,
                        onChanged: (value) =>
                            setState(() => _notifyAll = value),
                        title: const Text('通知全部用户'),
                        subtitle: const Text('同步发送站内信提醒'),
                        activeThumbColor: AppColors.primary,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          SafeArea(
            top: false,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 12, 20, 16),
              child: Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () => showAppToast(context, '草稿已保存'),
                      style: OutlinedButton.styleFrom(
                        minimumSize: const Size.fromHeight(50),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                      ),
                      child: const Text('保存草稿'),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: PrimaryButton(label: '立即发布', onPressed: _publish),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
