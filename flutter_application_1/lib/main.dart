import 'package:flutter/material.dart';
import 'screens/dashboard_screen.dart';
import 'config/theme.dart';

void main() {
  runApp(const RecruitmentProApp());
}

class RecruitmentProApp extends StatelessWidget {
  const RecruitmentProApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Recruitment Pro',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.darkTheme,
      home: DashboardScreen(),
    );
  }
}
