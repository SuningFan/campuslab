import 'package:campuslab/app/theme.dart';
import 'package:campuslab/data/mock_data.dart';
import 'package:campuslab/features/teacher/teacher_messages_page.dart';
import 'package:campuslab/features/teacher/teacher_profile_page.dart';
import 'package:campuslab/features/teacher/teacher_review_page.dart';
import 'package:campuslab/widgets/common.dart';
import 'package:flutter/material.dart';

class TeacherShell extends StatefulWidget {
  const TeacherShell({super.key, required this.onLogout});

  final VoidCallback onLogout;

  @override
  State<TeacherShell> createState() => _TeacherShellState();
}

class _TeacherShellState extends State<TeacherShell> {
  final GlobalKey<TeacherReviewPageState> _reviewKey = GlobalKey();
  int _currentIndex = 0;

  void _selectTab(int index) {
    setState(() => _currentIndex = index);
  }

  void _openMessages() {
    pushPage(
      context,
      TeacherMessagesPage(
        onAction: (key) {
          if (key == 'review') {
            Navigator.of(context).popUntil((route) => route.isFirst);
            _selectTab(0);
            _reviewKey.currentState?.showPending();
          }
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _currentIndex,
        children: [
          TeacherReviewPage(
            key: _reviewKey,
            initialReviews: teacherReviews,
            onOpenMessages: _openMessages,
          ),
          TeacherProfilePage(onLogout: widget.onLogout),
        ],
      ),
      bottomNavigationBar: Container(
        height: 76 + MediaQuery.paddingOf(context).bottom,
        padding: EdgeInsets.only(
          left: 18,
          right: 18,
          bottom: MediaQuery.paddingOf(context).bottom,
        ),
        decoration: const BoxDecoration(
          color: Colors.white,
          border: Border(top: BorderSide(color: AppColors.line)),
        ),
        child: Row(
          children: [
            _TeacherTab(
              icon: Icons.assignment_turned_in_rounded,
              label: '工作台',
              selected: _currentIndex == 0,
              onTap: () => _selectTab(0),
            ),
            _TeacherTab(
              icon: Icons.person_rounded,
              label: '我的',
              selected: _currentIndex == 1,
              onTap: () => _selectTab(1),
            ),
          ],
        ),
      ),
    );
  }
}

class _TeacherTab extends StatelessWidget {
  const _TeacherTab({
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
