import 'package:flutter/material.dart';

import 'theme/app_theme.dart';
import 'screens/home_screen.dart';
import 'screens/calendar_screen.dart';

void main() => runApp(const StudyPlannerApp());

const bool showCalendarScreen = false;

class StudyPlannerApp extends StatelessWidget {
  const StudyPlannerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Study Planner',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      home: showCalendarScreen ? const CalendarScreen() : const HomeScreen(),
    );
  }
}
