import 'package:campuslab/app/theme.dart';
import 'package:campuslab/widgets/common.dart';
import 'package:flutter/material.dart';

class AdminReportPage extends StatelessWidget {
  const AdminReportPage({super.key});

  static const _trend = [
    ('周一', 120, .60),
    ('周二', 156, .78),
    ('周三', 138, .69),
    ('周四', 172, .86),
    ('周五', 190, .95),
    ('周六', 98, .49),
    ('周日', 76, .38),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          const BackHeader(title: '预约数据报表'),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
              children: [
                SoftCard(
                  child: Row(
                    children: const [
                      _ReportMetric(label: '近 7 日预约', value: '950'),
                      _ReportMetric(label: '完成率', value: '87%'),
                      _ReportMetric(label: '取消率', value: '6%', warning: true),
                    ],
                  ),
                ),
                const SizedBox(height: 18),
                SoftCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SectionHeader(title: '预约趋势明细'),
                      const SizedBox(height: 16),
                      SizedBox(
                        height: 168,
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: _trend.map((item) {
                            return _ReportBar(
                              label: item.$1,
                              value: item.$2,
                              heightFactor: item.$3,
                            );
                          }).toList(),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 18),
                const SectionHeader(title: '实验室预约排行'),
                const SizedBox(height: 12),
                const _RankCard(name: '信息学院 A101 机房', count: 186, rate: 92),
                const _RankCard(name: '化工学院 B201 分析室', count: 141, rate: 84),
                const _RankCard(name: '物理学院 C301 光学室', count: 126, rate: 76),
                const _RankCard(name: '生科学院 D101 生物实验室', count: 97, rate: 64),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _ReportMetric extends StatelessWidget {
  const _ReportMetric({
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

class _ReportBar extends StatelessWidget {
  const _ReportBar({
    required this.label,
    required this.value,
    required this.heightFactor,
  });

  final String label;
  final int value;
  final double heightFactor;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          Text(
            '$value',
            style: const TextStyle(
              color: AppColors.ink2,
              fontSize: 10,
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 5),
          Flexible(
            child: FractionallySizedBox(
              heightFactor: heightFactor,
              alignment: Alignment.bottomCenter,
              child: Container(
                width: 24,
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.bottomCenter,
                    end: Alignment.topCenter,
                    colors: [AppColors.primary, Color(0xFF60A5FA)],
                  ),
                  borderRadius: BorderRadius.vertical(top: Radius.circular(6)),
                ),
              ),
            ),
          ),
          const SizedBox(height: 6),
          Text(
            label,
            style: const TextStyle(color: AppColors.ink4, fontSize: 10),
          ),
        ],
      ),
    );
  }
}

class _RankCard extends StatelessWidget {
  const _RankCard({
    required this.name,
    required this.count,
    required this.rate,
  });

  final String name;
  final int count;
  final int rate;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: SoftCard(
        child: Column(
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    name,
                    style: const TextStyle(
                      color: AppColors.ink1,
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
                Text(
                  '$count 次',
                  style: const TextStyle(
                    color: AppColors.primary,
                    fontSize: 13,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: LinearProgressIndicator(
                minHeight: 8,
                value: rate / 100,
                backgroundColor: const Color(0xFFF1F5F9),
                color: AppColors.primary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
