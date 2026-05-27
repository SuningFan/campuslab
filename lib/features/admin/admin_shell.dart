import 'package:campuslab/app/theme.dart';
import 'package:campuslab/features/admin/admin_announce_page.dart';
import 'package:campuslab/features/admin/admin_bookings_page.dart';
import 'package:campuslab/features/admin/admin_dashboard_page.dart';
import 'package:campuslab/features/admin/admin_devices_page.dart';
import 'package:campuslab/features/admin/admin_labs_page.dart';
import 'package:campuslab/features/admin/admin_messages_page.dart';
import 'package:campuslab/features/admin/admin_settings_page.dart';
import 'package:campuslab/features/admin/admin_violation_page.dart';
import 'package:campuslab/widgets/common.dart';
import 'package:flutter/material.dart';

class AdminShell extends StatefulWidget {
  const AdminShell({super.key, required this.onLogout});

  final VoidCallback onLogout;

  @override
  State<AdminShell> createState() => _AdminShellState();
}

class _AdminShellState extends State<AdminShell> {
  int _currentIndex = 0;

  void _selectTab(int index) {
    setState(() => _currentIndex = index);
  }

  void _openMessages() {
    pushPage(
      context,
      AdminMessagesPage(
        onAction: (key) {
          switch (key) {
            case 'devices':
              pushPage(context, const AdminDevicesPage());
            case 'rules':
              Navigator.of(context).popUntil((route) => route.isFirst);
              _selectTab(2);
            case 'settings':
              Navigator.of(context).popUntil((route) => route.isFirst);
              _selectTab(3);
          }
        },
      ),
    );
  }

  void _openBookings() => pushPage(context, const AdminBookingsPage());
  void _openDevices() => pushPage(context, const AdminDevicesPage());
  void _openAnnounce() => pushPage(context, const AdminAnnouncePage());

  @override
  Widget build(BuildContext context) {
    final titles = ['管理中心', '实验室管理', '违约配置', '系统设置'];
    return Scaffold(
      body: Column(
        children: [
          Container(
            padding: EdgeInsets.fromLTRB(
              12,
              MediaQuery.paddingOf(context).top + 8,
              20,
              14,
            ),
            decoration: const BoxDecoration(
              color: Colors.white,
              border: Border(bottom: BorderSide(color: AppColors.line)),
            ),
            child: Column(
              children: [
                Row(
                  children: [
                    IconButton(
                      onPressed: widget.onLogout,
                      icon: const Icon(Icons.chevron_left_rounded, size: 30),
                    ),
                    Expanded(
                      child: Text(
                        titles[_currentIndex],
                        style: const TextStyle(
                          color: AppColors.ink1,
                          fontSize: 20,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                    Stack(
                      clipBehavior: Clip.none,
                      children: [
                        IconButton(
                          onPressed: _openMessages,
                          icon: const Icon(Icons.notifications_none_rounded),
                        ),
                        const Positioned(
                          top: 7,
                          right: 8,
                          child: CircleAvatar(
                            radius: 8,
                            backgroundColor: AppColors.danger,
                            child: Text(
                              '4',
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
                ),
                const SizedBox(height: 6),
                const Row(
                  children: [
                    SizedBox(width: 48),
                    CircleAvatar(
                      radius: 18,
                      backgroundColor: AppColors.primarySoft,
                      child: Icon(
                        Icons.admin_panel_settings_rounded,
                        color: AppColors.primary,
                        size: 20,
                      ),
                    ),
                    SizedBox(width: 10),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '管理员',
                          style: TextStyle(
                            color: AppColors.ink2,
                            fontSize: 13,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        Text(
                          '系统管理权限',
                          style: TextStyle(color: AppColors.ink4, fontSize: 11),
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ),
          Expanded(
            child: IndexedStack(
              index: _currentIndex,
              children: [
                AdminDashboardPage(
                  onOpenBookings: _openBookings,
                  onOpenDevices: _openDevices,
                  onOpenAnnounce: _openAnnounce,
                  onSelectTab: _selectTab,
                ),
                AdminLabsPage(onOpenDevices: _openDevices),
                const AdminViolationPage(),
                AdminSettingsPage(onLogout: widget.onLogout),
              ],
            ),
          ),
        ],
      ),
      bottomNavigationBar: Container(
        height: 76 + MediaQuery.paddingOf(context).bottom,
        padding: EdgeInsets.only(
          left: 12,
          right: 12,
          bottom: MediaQuery.paddingOf(context).bottom,
        ),
        decoration: const BoxDecoration(
          color: Colors.white,
          border: Border(top: BorderSide(color: AppColors.line)),
        ),
        child: Row(
          children: [
            _AdminTab(
              icon: Icons.dashboard_rounded,
              label: '看板',
              selected: _currentIndex == 0,
              onTap: () => _selectTab(0),
            ),
            _AdminTab(
              icon: Icons.domain_rounded,
              label: '实验室',
              selected: _currentIndex == 1,
              onTap: () => _selectTab(1),
            ),
            _AdminTab(
              icon: Icons.rule_rounded,
              label: '违约配置',
              selected: _currentIndex == 2,
              onTap: () => _selectTab(2),
            ),
            _AdminTab(
              icon: Icons.settings_rounded,
              label: '系统设置',
              selected: _currentIndex == 3,
              onTap: () => _selectTab(3),
            ),
          ],
        ),
      ),
    );
  }
}

class _AdminTab extends StatelessWidget {
  const _AdminTab({
    required this.icon,
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final color = selected ? AppColors.primary : AppColors.ink4;
    return Expanded(
      child: InkWell(
        borderRadius: BorderRadius.circular(14),
        onTap: onTap,
        child: SizedBox(
          height: 56,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, color: color, size: 24),
              const SizedBox(height: 3),
              Text(
                label,
                style: TextStyle(
                  color: color,
                  fontSize: 10,
                  fontWeight: selected ? FontWeight.w800 : FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
