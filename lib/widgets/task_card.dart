import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

class TaskCard extends StatelessWidget {
  final String title;
  final String tag;
  final String time;
  final Color tagColor;
  final Color tagTextColor;
  final bool done;

  const TaskCard({
    super.key,
    required this.title,
    required this.tag,
    required this.time,
    required this.tagColor,
    required this.tagTextColor,
    this.done = false,
  });

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
      decoration: BoxDecoration(
        color: AppColors.taskCard,
        borderRadius: BorderRadius.circular(24),
        boxShadow: const [
          BoxShadow(color: Colors.black26, blurRadius: 8, offset: Offset(0, 4)),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 22,
            height: 22,
            decoration: BoxDecoration(
              color: AppColors.checkbox,
              borderRadius: BorderRadius.circular(4),
            ),
            child: done
                ? const Icon(Icons.check, size: 16, color: Colors.white)
                : null,
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: t.titleMedium),
                const SizedBox(height: 6),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 2,
                  ),
                  decoration: BoxDecoration(
                    color: tagColor,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Text(
                    tag,
                    style: TextStyle(fontSize: 10, color: tagTextColor),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Text(time, style: t.bodyMedium),
        ],
      ),
    );
  }
}
