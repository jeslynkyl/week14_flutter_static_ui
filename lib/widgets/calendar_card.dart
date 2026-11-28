import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

class CalendarCard extends StatelessWidget {
  const CalendarCard({super.key});

  static const _weekdays = ['S', 'M', 'T', 'W', 'T', 'F', 'S'];
  static const _leadingBlanks = 4; // September 1 falls on a Thursday
  static const _daysInMonth = 30;
  static const _selectedDay = 15;

  @override
  Widget build(BuildContext context) {
    final cells = <Widget>[
      for (final d in _weekdays)
        Center(
          child: Text(
            d,
            style: const TextStyle(
              fontSize: 12,
              color: Color.fromARGB(137, 1, 46, 13),
            ),
          ),
        ),
      for (var i = 0; i < _leadingBlanks; i++) const SizedBox.shrink(),
      for (var day = 1; day <= _daysInMonth; day++)
        Center(
          child: day == _selectedDay
              ? Container(
                  width: 40,
                  height: 40,
                  alignment: Alignment.center,
                  decoration: const BoxDecoration(
                    color: AppColors.calendarSelected,
                    shape: BoxShape.circle,
                  ),
                  child: Text(
                    '$day',
                    style: const TextStyle(color: Colors.white),
                  ),
                )
              : Text('$day', style: const TextStyle(fontSize: 14)),
        ),
    ];

    return Container(
      color: Colors.white,
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: GridView.count(
        crossAxisCount: 7,
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        children: cells,
      ),
    );
  }
}
