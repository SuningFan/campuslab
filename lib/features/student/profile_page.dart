import 'package:campuslab/app/role.dart';
import 'package:campuslab/app/theme.dart';
import 'package:campuslab/widgets/common.dart';
import 'package:flutter/material.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({
    super.key,
    required this.role,
    required this.onLogout,
    required this.onOpenMessages,
    required this.onOpenViolation,
    required this.onOpenFeedbacks,
  });

  final UserRole role;
  final VoidCallback onLogout;
  final VoidCallback onOpenMessages;
  final VoidCallback onOpenViolation;
  final VoidCallback onOpenFeedbacks;

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  int _avatarIndex = 0;

  static const _avatars = [
    ([AppColors.primary, Color(0xFF60A5FA)], '张'),
    ([Color(0xFF0F766E), Color(0xFF5EEAD4)], 'Z'),
    ([Color(0xFF7C3AED), Color(0xFFA78BFA)], 'S'),
    ([Color(0xFFEA580C), Color(0xFFFBBF24)], 'Lab'),
  ];

  Future<void> _confirmLogout() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('确认退出登录？'),
          content: const Text('退出后需要重新登录才能继续使用预约功能。'),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(false),
              child: const Text('取消'),
            ),
            TextButton(
              onPressed: () => Navigator.of(context).pop(true),
              style: TextButton.styleFrom(foregroundColor: AppColors.danger),
              child: const Text('退出'),
            ),
          ],
        );
      },
    );
    if (confirmed == true) {
      widget.onLogout();
    }
  }

  void _openAvatarSheet() {
    final pageContext = context;
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return Container(
          padding: const EdgeInsets.fromLTRB(20, 18, 20, 26),
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                '选择头像',
                style: TextStyle(
                  color: AppColors.ink1,
                  fontSize: 18,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 16),
              Row(
                children: List.generate(_avatars.length, (index) {
                  final avatar = _avatars[index];
                  final selected = _avatarIndex == index;
                  return Expanded(
                    child: InkWell(
                      borderRadius: BorderRadius.circular(18),
                      onTap: () {
                        setState(() => _avatarIndex = index);
                        Navigator.of(context).pop();
                        showAppToast(pageContext, '头像已更新');
                      },
                      child: Container(
                        height: 74,
                        margin: EdgeInsets.only(
                          right: index == _avatars.length - 1 ? 0 : 10,
                        ),
                        decoration: BoxDecoration(
                          border: Border.all(
                            color: selected
                                ? AppColors.primary
                                : AppColors.line,
                            width: selected ? 2 : 1,
                          ),
                          borderRadius: BorderRadius.circular(18),
                        ),
                        alignment: Alignment.center,
                        child: _AvatarBadge(
                          colors: avatar.$1,
                          text: avatar.$2,
                          size: 48,
                        ),
                      ),
                    ),
                  );
                }),
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final avatar = _avatars[_avatarIndex];
    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 24, 20, 28),
        children: [
          const Text(
            '我的',
            style: TextStyle(
              color: AppColors.ink1,
              fontSize: 20,
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 16),
          SoftCard(
            child: Row(
              children: [
                InkWell(
                  borderRadius: BorderRadius.circular(20),
                  onTap: _openAvatarSheet,
                  child: Stack(
                    clipBehavior: Clip.none,
                    children: [
                      _AvatarBadge(
                        colors: avatar.$1,
                        text: avatar.$2,
                        size: 58,
                      ),
                      Positioned(
                        right: -4,
                        bottom: -4,
                        child: Container(
                          width: 22,
                          height: 22,
                          decoration: BoxDecoration(
                            color: AppColors.primary,
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(color: Colors.white, width: 2),
                          ),
                          child: const Icon(
                            Icons.edit_rounded,
                            color: Colors.white,
                            size: 12,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        '张三',
                        style: TextStyle(
                          color: AppColors.ink1,
                          fontSize: 18,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        '${widget.role.label} · 信息学院 · 20240089',
                        style: const TextStyle(
                          color: AppColors.ink3,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          const Row(
            children: [
              Expanded(
                child: _StatCard(label: '本月预约', value: '8'),
              ),
              SizedBox(width: 10),
              Expanded(
                child: _StatCard(label: '已完成', value: '12'),
              ),
              SizedBox(width: 10),
              Expanded(
                child: _StatCard(label: '违约', value: '2', danger: true),
              ),
            ],
          ),
          const SizedBox(height: 22),
          const SectionHeader(title: '常用功能'),
          const SizedBox(height: 12),
          SoftCard(
            padding: EdgeInsets.zero,
            child: Column(
              children: [
                _ProfileMenuItem(
                  icon: Icons.notifications_none_rounded,
                  title: '消息通知',
                  subtitle: '审核结果、签到提醒和系统公告',
                  badge: '3',
                  onTap: widget.onOpenMessages,
                ),
                const _MenuDivider(),
                _ProfileMenuItem(
                  icon: Icons.error_outline_rounded,
                  title: '违约查询',
                  subtitle: '查看本月违约与历史记录',
                  onTap: widget.onOpenViolation,
                ),
                const _MenuDivider(),
                _ProfileMenuItem(
                  icon: Icons.rate_review_outlined,
                  title: '我的反馈',
                  subtitle: '实验室使用评价和设备报修',
                  onTap: widget.onOpenFeedbacks,
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),
          SizedBox(
            height: 48,
            child: TextButton.icon(
              onPressed: _confirmLogout,
              style: TextButton.styleFrom(
                backgroundColor: const Color(0xFFFEF2F2),
                foregroundColor: AppColors.danger,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                textStyle: const TextStyle(fontWeight: FontWeight.w800),
              ),
              icon: const Icon(Icons.logout_rounded),
              label: const Text('退出登录'),
            ),
          ),
        ],
      ),
    );
  }
}

class _AvatarBadge extends StatelessWidget {
  const _AvatarBadge({
    required this.colors,
    required this.text,
    required this.size,
  });

  final List<Color> colors;
  final String text;
  final double size;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        gradient: LinearGradient(colors: colors),
        borderRadius: BorderRadius.circular(size * 0.34),
      ),
      alignment: Alignment.center,
      child: Text(
        text,
        style: TextStyle(
          color: Colors.white,
          fontSize: text.length > 1 ? size * 0.22 : size * 0.42,
          fontWeight: FontWeight.w800,
        ),
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  const _StatCard({
    required this.label,
    required this.value,
    this.danger = false,
  });

  final String label;
  final String value;
  final bool danger;

  @override
  Widget build(BuildContext context) {
    return SoftCard(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
      child: Column(
        children: [
          Text(
            value,
            style: TextStyle(
              color: danger ? AppColors.danger : AppColors.ink1,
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

class _ProfileMenuItem extends StatelessWidget {
  const _ProfileMenuItem({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
    this.badge,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;
  final String? badge;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        child: Row(
          children: [
            Container(
              width: 38,
              height: 38,
              decoration: BoxDecoration(
                color: AppColors.primarySoft,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(icon, color: AppColors.primary, size: 22),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      color: AppColors.ink1,
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    subtitle,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(color: AppColors.ink3, fontSize: 11),
                  ),
                ],
              ),
            ),
            if (badge != null)
              Container(
                height: 20,
                constraints: const BoxConstraints(minWidth: 20),
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: AppColors.danger,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  badge!,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 10,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              )
            else
              const Icon(Icons.chevron_right_rounded, color: AppColors.ink4),
          ],
        ),
      ),
    );
  }
}

class _MenuDivider extends StatelessWidget {
  const _MenuDivider();

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.only(left: 66),
      child: Divider(height: 1, color: Color(0xFFF1F5F9)),
    );
  }
}
