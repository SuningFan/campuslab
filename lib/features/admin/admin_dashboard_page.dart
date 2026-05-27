import 'package:campuslab/app/theme.dart';
import 'package:campuslab/widgets/common.dart';
import 'package:flutter/material.dart';

class AdminDashboardPage extends StatelessWidget {
  const AdminDashboardPage({
    super.key,
    required this.onOpenBookings,
    required this.onOpenDevices,
    required this.onOpenAnnounce,
    required this.onSelectTab,
  });

  final VoidCallback onOpenBookings;
  final VoidCallback onOpenDevices;
  final VoidCallback onOpenAnnounce;
  final ValueChanged<int> onSelectTab;

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 18, 20, 24),
      children: [
        GridView.count(
          crossAxisCount: 2,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
          childAspectRatio: 1.12,
          children: [
            _StatCard(
              icon: Icons.group_rounded,
              label: '总用户数',
              value: '4,285',
              trend: '↑ 12% 较上月',
              onTap: () => onSelectTab(3),
            ),
            _StatCard(
              icon: Icons.domain_rounded,
              label: '实验室数',
              value: '86',
              trend: '↑ 3 间新增',
              onTap: () => onSelectTab(1),
            ),
            _StatCard(
              icon: Icons.event_available_rounded,
              label: '今日预约',
              value: '128',
              trend: '24 待审核',
              onTap: onOpenBookings,
            ),
            _StatCard(
              icon: Icons.error_outline_rounded,
              label: '违约总数',
              value: '12',
              trend: '本月新增 2 起',
              danger: true,
              onTap: () => onSelectTab(2),
            ),
          ],
        ),
        const SizedBox(height: 20),
        SoftCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SectionHeader(title: '预约趋势（近 7 天）', actionText: '查看完整报表 ›'),
              const SizedBox(height: 16),
              SizedBox(
                height: 150,
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: const [
                    _TrendBar(label: '周一', value: 120, heightFactor: .60),
                    _TrendBar(label: '周二', value: 156, heightFactor: .78),
                    _TrendBar(label: '周三', value: 138, heightFactor: .69),
                    _TrendBar(label: '周四', value: 172, heightFactor: .86),
                    _TrendBar(label: '周五', value: 190, heightFactor: .95),
                    _TrendBar(label: '周六', value: 98, heightFactor: .49),
                    _TrendBar(label: '周日', value: 76, heightFactor: .38),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 20),
        SoftCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: const [
              SectionHeader(title: '实验室使用率排行'),
              SizedBox(height: 12),
              _UsageRow(name: '信息学院 A101', value: 92),
              _UsageRow(name: '化工学院 B201', value: 84),
              _UsageRow(name: '物理学院 C301', value: 76),
              _UsageRow(name: '外国语学院 E501', value: 52),
            ],
          ),
        ),
        const SizedBox(height: 20),
        const SectionHeader(title: '快捷操作'),
        const SizedBox(height: 12),
        GridView.count(
          crossAxisCount: 2,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
          childAspectRatio: 1.45,
          children: [
            _QuickAction(
              icon: Icons.event_note_rounded,
              title: '预约管理',
              onTap: onOpenBookings,
            ),
            _QuickAction(
              icon: Icons.build_rounded,
              title: '设备管理',
              onTap: onOpenDevices,
            ),
            _QuickAction(
              icon: Icons.campaign_rounded,
              title: '发布公告',
              onTap: onOpenAnnounce,
            ),
            _QuickAction(
              icon: Icons.rule_rounded,
              title: '违约配置',
              onTap: () => onSelectTab(2),
            ),
          ],
        ),
      ],
    );
  }
}

class _StatCard extends StatelessWidget {
  const _StatCard({
    required this.icon,
    required this.label,
    required this.value,
    required this.trend,
    required this.onTap,
    this.danger = false,
  });

  final IconData icon;
  final String label;
  final String value;
  final String trend;
  final VoidCallback onTap;
  final bool danger;

  @override
  Widget build(BuildContext context) {
    return SoftCard(
      onTap: onTap,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 36,
                height: 36,
                decoration: BoxDecoration(
                  color: danger ? AppColors.dangerBg : AppColors.primarySoft,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(
                  icon,
                  color: danger ? AppColors.danger : AppColors.primary,
                  size: 20,
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  label,
                  style: const TextStyle(color: AppColors.ink3, fontSize: 12),
                ),
              ),
            ],
          ),
          const Spacer(),
          Text(
            value,
            style: const TextStyle(
              color: AppColors.ink1,
              fontSize: 26,
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 3),
          Text(
            trend,
            style: TextStyle(
              color: danger ? AppColors.danger : AppColors.success,
              fontSize: 11,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}

class _TrendBar extends StatelessWidget {
  const _TrendBar({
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
                width: 22,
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

class _UsageRow extends StatelessWidget {
  const _UsageRow({required this.name, required this.value});

  final String name;
  final int value;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  name,
                  style: const TextStyle(
                    color: AppColors.ink2,
                    fontSize: 12,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
              Text(
                '$value%',
                style: const TextStyle(
                  color: AppColors.primary,
                  fontSize: 12,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ],
          ),
          const SizedBox(height: 7),
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: LinearProgressIndicator(
              minHeight: 8,
              value: value / 100,
              backgroundColor: const Color(0xFFF1F5F9),
              color: AppColors.primary,
            ),
          ),
        ],
      ),
    );
  }
}

class _QuickAction extends StatelessWidget {
  const _QuickAction({
    required this.icon,
    required this.title,
    required this.onTap,
  });

  final IconData icon;
  final String title;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return SoftCard(
      onTap: onTap,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, color: AppColors.primary, size: 26),
          const SizedBox(height: 8),
          Text(
            title,
            style: const TextStyle(
              color: AppColors.ink2,
              fontSize: 13,
              fontWeight: FontWeight.w800,
            ),
          ),
        ],
      ),
    );
  }
}
