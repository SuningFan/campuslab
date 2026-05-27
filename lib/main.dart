import 'package:campuslab/app/role.dart';
import 'package:campuslab/app/theme.dart';
import 'package:campuslab/features/admin/admin_shell.dart';
import 'package:campuslab/features/auth/login_page.dart';
import 'package:campuslab/features/student/student_shell.dart';
import 'package:campuslab/features/teacher/teacher_shell.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const CampusLabApp());
}

class CampusLabApp extends StatefulWidget {
  const CampusLabApp({super.key});

  @override
  State<CampusLabApp> createState() => _CampusLabAppState();
}

class _CampusLabAppState extends State<CampusLabApp> {
  bool _isLoggedIn = false;
  UserRole _role = UserRole.student;

  void _login(UserRole role) {
    setState(() {
      _role = role;
      _isLoggedIn = true;
    });
  }

  void _logout() {
    setState(() {
      _role = UserRole.student;
      _isLoggedIn = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'CampusLab',
      theme: AppTheme.light,
      home: _isLoggedIn
          ? switch (_role) {
              UserRole.teacher => TeacherShell(onLogout: _logout),
              UserRole.admin => AdminShell(onLogout: _logout),
              UserRole.student => StudentShell(role: _role, onLogout: _logout),
            }
          : LoginPage(onLogin: _login),
    );
  }
}
