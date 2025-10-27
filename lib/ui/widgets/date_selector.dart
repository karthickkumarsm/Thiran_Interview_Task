import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../theme/app_colors.dart';

class WeekSelector extends StatefulWidget {
  final DateTime selectedDate;
  final Function(DateTime) onDateSelected;

  const WeekSelector({
    super.key,
    required this.selectedDate,
    required this.onDateSelected,
  });

  @override
  State<WeekSelector> createState() => _WeekSelectorState();
}

class _WeekSelectorState extends State<WeekSelector> {
  late DateTime _monday;

  @override
  void initState() {
    super.initState();
    _monday = widget.selectedDate.subtract(
      Duration(days: widget.selectedDate.weekday - 1),
    );
  }

  @override
  Widget build(BuildContext context) {
    final days = List.generate(4, (i) => _monday.add(Duration(days: i)));

    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: days.map((day) {
            final isSelected = widget.selectedDate.year == day.year &&
                widget.selectedDate.month == day.month &&
                widget.selectedDate.day == day.day;
            return GestureDetector(
              onTap: () => widget.onDateSelected(day),
              child: Container(
                width: 45,
                padding: const EdgeInsets.symmetric(vertical: 12),
                decoration: BoxDecoration(
                  color: isSelected ? AppColors.primary : AppColors.textOnDark.withOpacity(0.3),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  children: [
                    Text(
                      "${day.day}",
                      style: TextStyle(
                        color: isSelected ? AppColors.textOnDark : AppColors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      DateFormat.E().format(day), // Mon, Tue
                      style: TextStyle(
                        color: isSelected ? AppColors.textOnDark : AppColors.white,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ),
            );
          }).toList(),
        ),
      ],
    );
  }
}
