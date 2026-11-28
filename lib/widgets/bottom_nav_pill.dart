import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

class BottomNavPill extends StatelessWidget {
  final int activeIndex;
  const BottomNavPill({super.key, this.activeIndex = 0});

  static const _icons = [
    Icons.home,
    Icons.calendar_month_outlined,
    Icons.favorite_border,
    Icons.person_outline,
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 54,
      decoration: BoxDecoration(
        color: AppColors.navBar,
        borderRadius: BorderRadius.circular(30),
        boxShadow: const [
          BoxShadow(color: Colors.black26, blurRadius: 8, offset: Offset(0, 4)),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          for (var i = 0; i < _icons.length; i++)
            Icon(
              _icons[i],
              size: 28,
              color: i == activeIndex ? AppColors.forest : Colors.black87,
            ),
        ],
      ),
    );
  }
}
