import 'package:campuslab/app/theme.dart';
import 'package:campuslab/widgets/common.dart';
import 'package:flutter/material.dart';

class AnnouncementPage extends StatelessWidget {
  const AnnouncementPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          const BackHeader(title: '公告详情'),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(20, 12, 20, 28),
              children: const [
                Text(
                  '新学期实验室开放时间调整公告',
                  style: TextStyle(
                    color: AppColors.ink1,
                    fontSize: 24,
                    height: 1.25,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                SizedBox(height: 12),
                Row(
                  children: [
                    Text(
                      '实验中心办公室',
                      style: TextStyle(color: AppColors.primary, fontSize: 12),
                    ),
                    SizedBox(width: 10),
                    Text(
                      '今天 12:00',
                      style: TextStyle(color: AppColors.ink4, fontSize: 12),
                    ),
                    SizedBox(width: 10),
                    Text(
                      '阅读 1280',
                      style: TextStyle(color: AppColors.ink4, fontSize: 12),
                    ),
                  ],
                ),
                SizedBox(height: 24),
                Text(
                  '为更好地服务师生实验教学和科研需求，自 2026 年 6 月 1 日起，学校实验室开放时间将进行统一调整。',
                  style: TextStyle(
                    color: AppColors.ink2,
                    fontSize: 14,
                    height: 1.7,
                  ),
                ),
                SizedBox(height: 16),
                _OpeningTable(),
                SizedBox(height: 18),
                Text(
                  '请各位同学合理安排实验预约时间，预约成功后按时到场扫码签到。若因特殊情况无法使用，请在预约开始前及时取消。',
                  style: TextStyle(
                    color: AppColors.ink2,
                    fontSize: 14,
                    height: 1.7,
                  ),
                ),
                SizedBox(height: 16),
                Text(
                  '如有疑问，请联系实验中心办公室。',
                  style: TextStyle(
                    color: AppColors.ink2,
                    fontSize: 14,
                    height: 1.7,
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

class _OpeningTable extends StatelessWidget {
  const _OpeningTable();

  @override
  Widget build(BuildContext context) {
    return SoftCard(
      padding: EdgeInsets.zero,
      child: Column(
        children: const [
          _TableRow(label: '工作日', value: '08:00 - 22:00', header: true),
          Divider(height: 1, color: Color(0xFFF1F5F9)),
          _TableRow(label: '周末', value: '09:00 - 18:00'),
          Divider(height: 1, color: Color(0xFFF1F5F9)),
          _TableRow(label: '法定节假日', value: '09:00 - 18:00'),
        ],
      ),
    );
  }
}

class _TableRow extends StatelessWidget {
  const _TableRow({
    required this.label,
    required this.value,
    this.header = false,
  });

  final String label;
  final String value;
  final bool header;

  @override
  Widget build(BuildContext context) {
    return Container(
      color: header ? AppColors.primarySoft : Colors.white,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      child: Row(
        children: [
          Expanded(
            child: Text(
              label,
              style: TextStyle(
                color: header ? AppColors.primary : AppColors.ink2,
                fontSize: 13,
                fontWeight: FontWeight.w800,
              ),
            ),
          ),
          Text(
            value,
            style: const TextStyle(
              color: AppColors.ink1,
              fontSize: 13,
              fontWeight: FontWeight.w800,
            ),
          ),
        ],
      ),
    );
  }
}
