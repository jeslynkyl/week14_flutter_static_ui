import 'package:flutter/material.dart';

import '../theme/app_theme.dart';
import '../widgets/add_fab.dart';
import '../widgets/app_header.dart';
import '../widgets/bottom_nav_pill.dart';
import '../widgets/progress_card.dart';
import '../widgets/task_card.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          // Layer 1: background image
          Image.asset('assets/images/background.png', fit: BoxFit.cover),

          // Layer 2: content
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(24, 16, 24, 0),
              child: Column(
                children: [
                  const AppHeader(),
                  const SizedBox(height: 20),
                  const ProgressCard(),
                  const SizedBox(height: 24),
                  Expanded(
                    child: SingleChildScrollView(
                      padding: const EdgeInsets.fromLTRB(8, 0, 8, 160),
                      child: const Column(
                        children: [
                          TaskCard(
                            title: 'Math - Chapter 5 & 6 Review',
                            tag: 'Mathematics',
                            time: '9:00 AM',
                            tagColor: AppColors.tagMath,
                            tagTextColor: AppColors.tagMathText,
                          ),
                          SizedBox(height: 16),
                          TaskCard(
                            title: 'Physics - Pages 10-11 Problem Set',
                            tag: 'Physics',
                            time: '1:00 PM',
                            tagColor: AppColors.tagPhysics,
                            tagTextColor: AppColors.tagPhysicsText,
                          ),
                          SizedBox(height: 16),
                          TaskCard(
                            title: 'Reading - Life and Works of Rizal',
                            tag: 'History',
                            time: '8:30 PM',
                            tagColor: AppColors.tagHistory,
                            tagTextColor: AppColors.tagHistoryText,
                            done: true,
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Layer 3: floating "+" button
          const Positioned(right: 24, bottom: 100, child: AddFab()),

          // Layer 4: floating bottom nav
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
