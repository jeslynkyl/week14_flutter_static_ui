import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

class AppHeader extends StatelessWidget {
  const AppHeader({super.key});

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;
    return Row(
      children: [
        Image.asset(
          'assets/images/logo.png',
          width: 60,
          height: 60,
          fit: BoxFit.contain,
        ),
        const SizedBox(width: 7),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Study Planner', style: t.titleLarge),
              Text('Today, September 18', style: t.bodySmall),
            ],
          ),
        ),
        const Icon(Icons.notifications_none, size: 36, color: AppColors.forest),
      ],
    );
  }
}
