import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../model/task.dart';
import 'task_details.dart';
import '../../theme/app_colors.dart';

class TaskTile extends StatelessWidget {
  final Task task;
  final bool big;

  const TaskTile({super.key, required this.task, this.big = false});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => TaskDetails(task: task),
          ),
        );
      },
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 6),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: const Color.fromARGB(255, 126, 85, 186).withOpacity(0.2), // light purple bg
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: const Color.fromARGB(255, 56, 52, 52).withOpacity(0.05),
              blurRadius: 6,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Row(
          children: [
            Icon(
              Icons.event_note,
              size: big ? 36 : 28,
              color: AppColors.primary,
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    task.title,
                    style: TextStyle(
                      fontSize: big ? 18 : 16,
                      fontWeight: FontWeight.bold,
                      color: AppColors.primary,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    "${DateFormat.jm().format(task.startTime)} - ${DateFormat.jm().format(task.endTime)}",
                    style: TextStyle(
                      fontSize: big ? 14 : 12,
                      color: Colors.grey[700],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
