import 'package:campuslab/app/role.dart';
import 'package:campuslab/app/theme.dart';
import 'package:campuslab/data/mock_data.dart';
import 'package:campuslab/features/student/announcement_page.dart';
import 'package:campuslab/features/student/booking_form_page.dart';
import 'package:campuslab/features/student/bookings_page.dart';
import 'package:campuslab/features/student/feedback_page.dart';
import 'package:campuslab/features/student/home_page.dart';
import 'package:campuslab/features/student/in_use_page.dart';
import 'package:campuslab/features/student/lab_detail_page.dart';
import 'package:campuslab/features/student/labs_page.dart';
import 'package:campuslab/features/student/messages_page.dart';
import 'package:campuslab/features/student/my_feedback_page.dart';
import 'package:campuslab/features/student/profile_page.dart';
import 'package:campuslab/features/student/scan_page.dart';
import 'package:flutter/material.dart';

import 'package:campuslab/features/student/violation_page.dart';
import 'package:campuslab/widgets/common.dart';

class StudentShell extends StatefulWidget {
  const StudentShell({super.key, required this.role, required this.onLogout});

  final UserRole role;
  final VoidCallback onLogout;

  @override
  State<StudentShell> createState() => _StudentShellState();
}

class _StudentShellState extends State<StudentShell> {
  int _currentIndex = 0;

  void _selectTab(int index) {
    setState(() => _currentIndex = index);
  }

  void _selectRootTab(int index) {
    Navigator.of(context).popUntil((route) => route.isFirst);
    _selectTab(index);
  }

  void _openLabDetail(Lab lab) {
    pushPage(context, LabDetailPage(lab: lab, onBook: () => _openBooking(lab)));
  }

  void _openBooking(Lab lab) {
    pushPage(
      context,
      BookingFormPage(
        lab: lab,
        onViewBookings: () => _selectRootTab(2),
        onBackHome: () => _selectRootTab(0),
      ),
    );
  }

  void _openMessages() {
    pushPage(context, MessagesPage(onAction: _handleMessageAction));
  }

  void _openAnnouncement() {
    pushPage(context, const AnnouncementPage());
  }

  void _openViolation() {
    pushPage(context, const ViolationPage());
  }

  void _openScan() {
    pushPage(context, ScanPage(onSuccess: _openInUse));
  }

  void _openInUse() {
    pushPage(
      context,
      InUsePage(onFeedback: _openFeedback, onMessages: _openMessages),
    );
  }

  void _openFeedback() {
    pushPage(context, FeedbackPage(onDone: () => _selectRootTab(0)));
  }

  void _openMyFeedbacks() {
    pushPage(context, const MyFeedbackPage());
  }

  void _handleMessageAction(String actionKey) {
    switch (actionKey) {
      case 'bookings':
        _selectRootTab(2);
        return;
      case 'scan':
        _openScan();
        return;
      case 'announcement':
        _openAnnouncement();
        return;
      case 'labs':
        _selectRootTab(1);
        return;
      case 'violation':
        _openViolation();
        return;
      default:
        return;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _currentIndex,
        children: [
          HomePage(
            onSelectTab: _selectTab,
            onOpenMessages: _openMessages,
            onOpenAnnouncement: _openAnnouncement,
            onOpenScan: _openScan,
            onOpenInUse: _openInUse,
            onOpenViolation: _openViolation,
            onOpenLabDetail: _openLabDetail,
          ),
          LabsPage(
            onOpenLabDetail: _openLabDetail,
            onOpenBooking: _openBooking,
          ),
          BookingsPage(
            onOpenScan: _openScan,
            onOpenInUse: _openInUse,
            onOpenBooking: _openBooking,
          ),
          ProfilePage(
            role: widget.role,
            onLogout: widget.onLogout,
            onOpenMessages: _openMessages,
            onOpenViolation: _openViolation,
            onOpenFeedbacks: _openMyFeedbacks,
          ),
        ],
      ),
      bottomNavigationBar: Container(
        height: 76 + MediaQuery.paddingOf(context).bottom,
        padding: EdgeInsets.only(
          left: 16,
          right: 16,
          bottom: MediaQuery.paddingOf(context).bottom,
        ),
        decoration: const BoxDecoration(
          color: Colors.white,
          border: Border(top: BorderSide(color: AppColors.line)),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _BottomTab(
              icon: Icons.home_rounded,
              label: '首页',
              selected: _currentIndex == 0,
              onTap: () => _selectTab(0),
            ),
            _BottomTab(
              icon: Icons.domain_rounded,
              label: '实验室',
              selected: _currentIndex == 1,
              onTap: () => _selectTab(1),
            ),
            _BottomTab(
              icon: Icons.calendar_month_rounded,
              label: '预约',
              selected: _currentIndex == 2,
              onTap: () => _selectTab(2),
            ),
            _BottomTab(
              icon: Icons.person_rounded,
              label: '我的',
              selected: _currentIndex == 3,
              onTap: () => _selectTab(3),
            ),
          ],
        ),
      ),
    );
  }
}

class _BottomTab extends StatelessWidget {
  const _BottomTab({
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
              Icon(icon, color: color, size: 25),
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
