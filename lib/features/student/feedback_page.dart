import 'package:campuslab/app/theme.dart';
import 'package:campuslab/widgets/common.dart';
import 'package:flutter/material.dart';

class FeedbackPage extends StatefulWidget {
  const FeedbackPage({super.key, required this.onDone});

  final VoidCallback onDone;

  @override
  State<FeedbackPage> createState() => _FeedbackPageState();
}

class _FeedbackPageState extends State<FeedbackPage> {
  int _rating = 5;
  final Set<String> _selectedTags = {'设备正常'};
  final _controller = TextEditingController(text: '环境整洁，设备运行稳定。');

  static const _tags = ['设备正常', '网络异常', '投影故障', '座位损坏', '环境问题'];

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _submit() {
    showTodoSnack(context, '反馈已提交');
    widget.onDone();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          BackHeader(
            title: '使用反馈',
            trailing: TextButton(
              onPressed: widget.onDone,
              child: const Text('跳过'),
            ),
          ),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
              children: [
                const Text(
                  '请评价本次实验室使用体验',
                  style: TextStyle(
                    color: AppColors.ink1,
                    fontSize: 20,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 8),
                const Text(
                  '你的反馈将帮助实验中心持续改进服务。',
                  style: TextStyle(color: AppColors.ink3, fontSize: 13),
                ),
                const SizedBox(height: 24),
                SoftCard(
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: List.generate(5, (index) {
                          final active = index < _rating;
                          return IconButton(
                            onPressed: () =>
                                setState(() => _rating = index + 1),
                            icon: Icon(
                              active
                                  ? Icons.star_rounded
                                  : Icons.star_border_rounded,
                              color: const Color(0xFFF59E0B),
                              size: 34,
                            ),
                          );
                        }),
                      ),
                      Text(
                        _rating >= 4 ? '体验很好' : '仍需改进',
                        style: const TextStyle(
                          color: AppColors.ink2,
                          fontSize: 13,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 18),
                const SectionHeader(title: '设备报修标签'),
                const SizedBox(height: 10),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: _tags.map((tag) {
                    final active = _selectedTags.contains(tag);
                    return FilterChip(
                      label: Text(tag),
                      selected: active,
                      showCheckmark: false,
                      selectedColor: AppColors.primary,
                      backgroundColor: Colors.white,
                      side: BorderSide(
                        color: active ? AppColors.primary : AppColors.line,
                      ),
                      labelStyle: TextStyle(
                        color: active ? Colors.white : AppColors.ink2,
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                      ),
                      onSelected: (_) {
                        setState(() {
                          active
                              ? _selectedTags.remove(tag)
                              : _selectedTags.add(tag);
                        });
                      },
                    );
                  }).toList(),
                ),
                const SizedBox(height: 18),
                const SectionHeader(title: '补充说明'),
                const SizedBox(height: 10),
                TextField(
                  controller: _controller,
                  minLines: 5,
                  maxLines: 7,
                  decoration: const InputDecoration(hintText: '请输入使用感受或设备异常描述'),
                ),
                const SizedBox(height: 18),
                const SectionHeader(title: '上传照片'),
                const SizedBox(height: 10),
                Container(
                  height: 106,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: AppColors.line),
                  ),
                  child: const Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.add_photo_alternate_outlined,
                          color: AppColors.ink4,
                        ),
                        SizedBox(height: 8),
                        Text(
                          '添加照片',
                          style: TextStyle(color: AppColors.ink3, fontSize: 12),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          SafeArea(
            top: false,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 12, 20, 16),
              child: PrimaryButton(label: '提交反馈', onPressed: _submit),
            ),
          ),
        ],
      ),
    );
  }
}
