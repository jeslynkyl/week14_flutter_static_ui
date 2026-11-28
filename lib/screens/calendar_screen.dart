import 'package:flutter/material.dart';

import '../widgets/add_fab.dart';
import '../widgets/app_header.dart';
import '../widgets/bottom_nav_pill.dart';
import '../widgets/calendar_card.dart';
import '../widgets/progress_card.dart';

class CalendarScreen extends StatelessWidget {
  const CalendarScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          Image.asset('assets/images/background.png', fit: BoxFit.cover),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(24, 16, 24, 0),
              child: Column(
                children: [
                  const AppHeader(),
                  const SizedBox(height: 20),
                  const ProgressCard(),
                  const SizedBox(height: 36),
                  const Expanded(
                    child: SingleChildScrollView(
                      padding: EdgeInsets.only(bottom: 160),
                      child: CalendarCard(),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const Positioned(right: 24, bottom: 100, child: AddFab()),
          const Positioned(
            left: 12,
            right: 12,
            bottom: 24,
            child: BottomNavPill(activeIndex: 0),
          ),
        ],
      ),
    );
  }
}
