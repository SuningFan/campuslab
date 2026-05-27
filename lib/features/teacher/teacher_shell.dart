import 'package:campuslab/data/mock_data.dart';
import 'package:campuslab/features/teacher/teacher_messages_page.dart';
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

  void _openMessages() {
    pushPage(
      context,
      TeacherMessagesPage(
        onAction: (key) {
          if (key == 'review') {
            Navigator.of(context).popUntil((route) => route.isFirst);
            _reviewKey.currentState?.showPending();
          }
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return TeacherReviewPage(
      key: _reviewKey,
      initialReviews: teacherReviews,
      onLogout: widget.onLogout,
      onOpenMessages: _openMessages,
    );
  }
}
