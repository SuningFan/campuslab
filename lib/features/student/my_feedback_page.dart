import 'package:campuslab/app/theme.dart';
import 'package:campuslab/widgets/common.dart';
import 'package:flutter/material.dart';

class MyFeedbackPage extends StatelessWidget {
  const MyFeedbackPage({super.key});

  static const _records = [
    _FeedbackRecord(
      title: 'A101 机房使用反馈',
      lab: '信息学院 A101 机房',
      time: '2026-05-20 16:12',
      content: '设备运行稳定，网络较流畅，建议补充备用鼠标。',
      score: 5,
      status: '已采纳',
      isRepair: false,
    ),
    _FeedbackRecord(
      title: '投影仪画面偏色',
      lab: '化工学院 B201 分析室',
      time: '2026-05-19 17:40',
      content: '投影仪画面偏黄，影响实验演示观看。',
      score: 3,
      status: '处理中',
      isRepair: true,
    ),
    _FeedbackRecord(
      title: 'C301 光学室预约体验',
      lab: '物理学院 C301 光学室',
      time: '2026-05-18 12:05',
      content: '预约流程清晰，设备清单展示完整。',
      score: 4,
      status: '已记录',
      isRepair: false,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          const BackHeader(title: '我的反馈'),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
              children: [
                SoftCard(
                  child: Row(
                    children: const [
                      _FeedbackMetric(label: '总反馈', value: '3'),
                      _FeedbackMetric(label: '已处理', value: '2'),
                      _FeedbackMetric(label: '处理中', value: '1', warning: true),
                    ],
                  ),
                ),
                const SizedBox(height: 18),
                const SectionHeader(title: '反馈记录'),
                const SizedBox(height: 12),
                ..._records.map(
                  (record) => Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: _FeedbackCard(record: record),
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

class _FeedbackRecord {
  const _FeedbackRecord({
    required this.title,
    required this.lab,
    required this.time,
    required this.content,
    required this.score,
    required this.status,
    required this.isRepair,
  });

  final String title;
  final String lab;
  final String time;
  final String content;
  final int score;
  final String status;
  final bool isRepair;
}

class _FeedbackMetric extends StatelessWidget {
  const _FeedbackMetric({
    required this.label,
    required this.value,
    this.warning = false,
  });

  final String label;
  final String value;
  final bool warning;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        children: [
          Text(
            value,
            style: TextStyle(
              color: warning ? AppColors.warning : AppColors.ink1,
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

class _FeedbackCard extends StatelessWidget {
  const _FeedbackCard({required this.record});

  final _FeedbackRecord record;

  @override
  Widget build(BuildContext context) {
    final tone = record.isRepair
        ? (AppColors.warning, AppColors.warningBg)
        : (AppColors.primary, AppColors.primarySoft);
    return SoftCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 42,
                height: 42,
                decoration: BoxDecoration(
                  color: tone.$2,
                  borderRadius: BorderRadius.circular(13),
                ),
                child: Icon(
                  record.isRepair
                      ? Icons.build_circle_outlined
                      : Icons.rate_review_outlined,
                  color: tone.$1,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      record.title,
                      style: const TextStyle(
                        color: AppColors.ink1,
                        fontSize: 14,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      '${record.lab} · ${record.time}',
                      style: const TextStyle(
                        color: AppColors.ink3,
                        fontSize: 11,
                      ),
                    ),
                  ],
                ),
              ),
              StatusChip(
                label: record.status,
                foreground: record.status == '处理中'
                    ? AppColors.warning
                    : AppColors.success,
                background: record.status == '处理中'
                    ? AppColors.warningBg
                    : AppColors.successBg,
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            record.content,
            style: const TextStyle(
              color: AppColors.ink2,
              fontSize: 12,
              height: 1.45,
            ),
          ),
          const SizedBox(height: 10),
          Row(
            children: List.generate(5, (index) {
              return Icon(
                index < record.score
                    ? Icons.star_rounded
                    : Icons.star_border_rounded,
                color: AppColors.warning,
                size: 18,
              );
            }),
          ),
        ],
      ),
    );
  }
}
