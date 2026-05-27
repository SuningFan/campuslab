import 'dart:async';

import 'package:campuslab/app/theme.dart';
import 'package:campuslab/data/mock_data.dart';
import 'package:campuslab/widgets/common.dart';
import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  const HomePage({
    super.key,
    required this.onSelectTab,
    required this.onOpenMessages,
    required this.onOpenAnnouncement,
    required this.onOpenScan,
    required this.onOpenInUse,
    required this.onOpenViolation,
    required this.onOpenLabDetail,
  });

  final ValueChanged<int> onSelectTab;
  final VoidCallback onOpenMessages;
  final VoidCallback onOpenAnnouncement;
  final VoidCallback onOpenScan;
  final VoidCallback onOpenInUse;
  final VoidCallback onOpenViolation;
  final ValueChanged<Lab> onOpenLabDetail;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Stack(
        children: [
          ListView(
            padding: const EdgeInsets.fromLTRB(20, 24, 20, 28),
            children: [
              _HomeHeader(onOpenMessages: onOpenMessages),
              const SizedBox(height: 22),
              _AnnouncementBanner(onOpenAnnouncement: onOpenAnnouncement),
              const SizedBox(height: 28),
              _QuickActions(
                onSelectTab: onSelectTab,
                onOpenScan: onOpenScan,
                onOpenViolation: onOpenViolation,
              ),
              const SizedBox(height: 28),
              SectionHeader(
                title: '进行中的预约',
                actionText: '查看详情',
                onAction: () => onSelectTab(2),
              ),
              const SizedBox(height: 10),
              SoftCard(
                onTap: onOpenInUse,
                padding: const EdgeInsets.all(0),
                child: const _ActiveBookingCard(),
              ),
              const SizedBox(height: 28),
              const SectionHeader(title: '常用实验室'),
              const SizedBox(height: 12),
              SizedBox(
                height: 184,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemCount: 2,
                  separatorBuilder: (_, _) => const SizedBox(width: 14),
                  itemBuilder: (context, index) {
                    return _RecommendedLabCard(
                      lab: labs[index],
                      onTap: () => onOpenLabDetail(labs[index]),
                    );
                  },
                ),
              ),
            ],
          ),
          Positioned(
            right: 20,
            bottom: 20,
            child: FloatingActionButton(
              backgroundColor: AppColors.primary,
              foregroundColor: Colors.white,
              elevation: 8,
              onPressed: onOpenScan,
              child: const Icon(Icons.qr_code_scanner_rounded),
            ),
          ),
        ],
      ),
    );
  }
}

class _HomeHeader extends StatelessWidget {
  const _HomeHeader({required this.onOpenMessages});

  final VoidCallback onOpenMessages;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('下午好，', style: TextStyle(color: AppColors.ink3, fontSize: 14)),
            SizedBox(height: 2),
            Text(
              '张三 同学',
              style: TextStyle(
                color: AppColors.ink1,
                fontSize: 20,
                fontWeight: FontWeight.w800,
              ),
            ),
          ],
        ),
        Stack(
          clipBehavior: Clip.none,
          children: [
            IconButton(
              onPressed: onOpenMessages,
              icon: const Icon(
                Icons.notifications_none_rounded,
                color: AppColors.ink2,
                size: 28,
              ),
            ),
            Positioned(
              top: 6,
              right: 8,
              child: Container(
                height: 17,
                constraints: const BoxConstraints(minWidth: 17),
                padding: const EdgeInsets.symmetric(horizontal: 4),
                decoration: BoxDecoration(
                  color: AppColors.danger,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: Colors.white, width: 2),
                ),
                alignment: Alignment.center,
                child: const Text(
                  '3',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 9,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _AnnouncementBanner extends StatefulWidget {
  const _AnnouncementBanner({required this.onOpenAnnouncement});

  final VoidCallback onOpenAnnouncement;

  @override
  State<_AnnouncementBanner> createState() => _AnnouncementBannerState();
}

class _AnnouncementBannerState extends State<_AnnouncementBanner> {
  static const _notices = [
    _BannerNotice(
      title: '新学期实验室开放时间调整',
      summary: '工作日延长至 22:00，周末开放至 18:00',
      icon: Icons.campaign_rounded,
      colors: [AppColors.primaryDark, AppColors.primary, Color(0xFF3B82F6)],
    ),
    _BannerNotice(
      title: 'A101 机房周五晚间维护',
      summary: '19:00 后暂停预约，已预约同学请改选时段',
      icon: Icons.build_circle_rounded,
      colors: [Color(0xFF0F766E), Color(0xFF14B8A6), Color(0xFF38BDF8)],
    ),
    _BannerNotice(
      title: '端午假期实验室开放安排',
      summary: '假期每日 09:00 - 18:00 开放部分实验室',
      icon: Icons.event_available_rounded,
      colors: [Color(0xFF7C2D12), Color(0xFFEA580C), Color(0xFFF59E0B)],
    ),
  ];

  late final PageController _controller;
  Timer? _timer;
  int _index = 0;

  @override
  void initState() {
    super.initState();
    _controller = PageController();
    _timer = Timer.periodic(const Duration(seconds: 4), (_) {
      if (!mounted || !_controller.hasClients) return;
      final next = (_index + 1) % _notices.length;
      _controller.animateToPage(
        next,
        duration: const Duration(milliseconds: 320),
        curve: Curves.easeOutCubic,
      );
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(18),
      onTap: widget.onOpenAnnouncement,
      child: Container(
        height: 128,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(18),
          boxShadow: cardShadow,
        ),
        clipBehavior: Clip.antiAlias,
        child: PageView.builder(
          controller: _controller,
          itemCount: _notices.length,
          onPageChanged: (value) => setState(() => _index = value),
          itemBuilder: (context, index) {
            final notice = _notices[index];
            return _BannerPanel(
              notice: notice,
              activeIndex: _index,
              count: _notices.length,
            );
          },
        ),
      ),
    );
  }
}

class _BannerNotice {
  const _BannerNotice({
    required this.title,
    required this.summary,
    required this.icon,
    required this.colors,
  });

  final String title;
  final String summary;
  final IconData icon;
  final List<Color> colors;
}

class _BannerPanel extends StatelessWidget {
  const _BannerPanel({
    required this.notice,
    required this.activeIndex,
    required this.count,
  });

  final _BannerNotice notice;
  final int activeIndex;
  final int count;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: notice.colors,
        ),
      ),
      child: Stack(
        children: [
          Positioned(
            right: -18,
            bottom: -28,
            child: Icon(
              notice.icon,
              size: 120,
              color: Colors.white.withValues(alpha: 0.14),
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text(
                '通知公告',
                style: TextStyle(
                  color: Color(0xFFE0F2FE),
                  fontSize: 10,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 7),
              Text(
                notice.title,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  height: 1.25,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                notice.summary,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  color: Color(0xFFE0F2FE),
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 12),
              Row(
                children: List.generate(count, (index) {
                  return Padding(
                    padding: const EdgeInsets.only(right: 5),
                    child: _PagerDot(active: index == activeIndex),
                  );
                }),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _PagerDot extends StatelessWidget {
  const _PagerDot({required this.active});

  final bool active;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: active ? 16 : 6,
      height: 4,
      decoration: BoxDecoration(
        color: active ? Colors.white : const Color(0x993B82F6),
        borderRadius: BorderRadius.circular(20),
      ),
    );
  }
}

class _QuickActions extends StatelessWidget {
  const _QuickActions({
    required this.onSelectTab,
    required this.onOpenScan,
    required this.onOpenViolation,
  });

  final ValueChanged<int> onSelectTab;
  final VoidCallback onOpenScan;
  final VoidCallback onOpenViolation;

  @override
  Widget build(BuildContext context) {
    final actions = [
      _QuickActionData(
        '预约实验',
        Icons.domain_add_rounded,
        AppColors.primarySoft,
        AppColors.primary,
        () => onSelectTab(1),
      ),
      _QuickActionData(
        '扫码签到',
        Icons.qr_code_scanner_rounded,
        const Color(0xFFFFFBEB),
        const Color(0xFFD97706),
        onOpenScan,
      ),
      _QuickActionData(
        '我的预约',
        Icons.event_available_rounded,
        const Color(0xFFF0FDF4),
        AppColors.success,
        () => onSelectTab(2),
      ),
      _QuickActionData(
        '违约查询',
        Icons.error_outline_rounded,
        const Color(0xFFFEF2F2),
        AppColors.danger,
        onOpenViolation,
        badge: '2',
      ),
    ];

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: actions.map((action) {
        return Expanded(child: _QuickAction(data: action));
      }).toList(),
    );
  }
}

class _QuickAction extends StatelessWidget {
  const _QuickAction({required this.data});

  final _QuickActionData data;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(14),
      onTap: data.onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 4),
        child: Column(
          children: [
            Stack(
              clipBehavior: Clip.none,
              children: [
                Container(
                  width: 50,
                  height: 50,
                  decoration: BoxDecoration(
                    color: data.background,
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Icon(data.icon, color: data.foreground, size: 26),
                ),
                if (data.badge != null)
                  Positioned(
                    top: -4,
                    right: -5,
                    child: CircleAvatar(
                      radius: 10,
                      backgroundColor: AppColors.danger,
                      child: Text(
                        data.badge!,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 10,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              data.label,
              style: const TextStyle(
                color: AppColors.ink2,
                fontSize: 12,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ActiveBookingCard extends StatelessWidget {
  const _ActiveBookingCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.primary,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Stack(
        children: [
          Positioned(
            right: -20,
            bottom: -28,
            child: Icon(
              Icons.schedule_rounded,
              size: 112,
              color: Colors.white.withValues(alpha: 0.1),
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '信息学院 A101 机房',
                          style: TextStyle(
                            color: Color(0xFFBFDBFE),
                            fontSize: 12,
                          ),
                        ),
                        SizedBox(height: 4),
                        Text(
                          '计算机组成原理实验室',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 18,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 5,
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0xFF2563EB),
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: const Text(
                      '使用中',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 10,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 18),
              const Row(
                children: [
                  _TimeInfo(label: '剩余时间', value: '00:45:12', large: true),
                  SizedBox(width: 18),
                  SizedBox(
                    height: 34,
                    child: VerticalDivider(color: Color(0xFF3B82F6)),
                  ),
                  SizedBox(width: 18),
                  _TimeInfo(label: '结束时间', value: '16:00'),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _TimeInfo extends StatelessWidget {
  const _TimeInfo({
    required this.label,
    required this.value,
    this.large = false,
  });

  final String label;
  final String value;
  final bool large;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            color: Color(0xFFBFDBFE),
            fontSize: 10,
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 3),
        Text(
          value,
          style: TextStyle(
            color: Colors.white,
            fontSize: large ? 24 : 18,
            fontWeight: FontWeight.w800,
            fontFeatures: const [FontFeature.tabularFigures()],
          ),
        ),
      ],
    );
  }
}

class _RecommendedLabCard extends StatelessWidget {
  const _RecommendedLabCard({required this.lab, required this.onTap});

  final Lab lab;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 208,
      child: SoftCard(
        onTap: onTap,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            LabVisual(lab: lab, height: 92),
            const SizedBox(height: 12),
            Text(
              lab.name.replaceFirst('信息学院 ', '').replaceFirst('化工学院 ', ''),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                color: AppColors.ink1,
                fontSize: 14,
                fontWeight: FontWeight.w800,
              ),
            ),
            const SizedBox(height: 5),
            Row(
              children: [
                const Icon(
                  Icons.location_on_rounded,
                  size: 14,
                  color: AppColors.primary,
                ),
                const SizedBox(width: 3),
                Expanded(
                  child: Text(
                    '${lab.floor} · 可容纳 ${lab.capacity} 人',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(color: AppColors.ink3, fontSize: 12),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _QuickActionData {
  const _QuickActionData(
    this.label,
    this.icon,
    this.background,
    this.foreground,
    this.onTap, {
    this.badge,
  });

  final String label;
  final IconData icon;
  final Color background;
  final Color foreground;
  final VoidCallback onTap;
  final String? badge;
}
