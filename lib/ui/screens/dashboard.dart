import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import '../../data/task_provider.dart';
import '../../theme/app_colors.dart';
import 'add_task.dart';
import '../widgets/task_tile.dart';
import '../widgets/date_selector.dart';

class Dashboard extends StatefulWidget {
  const Dashboard({super.key});

  @override
  State<Dashboard> createState() => _DashboardState();
}

class _DashboardState extends State<Dashboard> {
  DateTime _selectedDate = DateTime.now();

  @override
  Widget build(BuildContext context) {
    final taskProvider = Provider.of<TaskProvider>(context);

    // filter tasks for the selected day
    final tasksForDay = taskProvider.tasks.where((task) =>
        task.date.year == _selectedDate.year &&
        task.date.month == _selectedDate.month &&
        task.date.day == _selectedDate.day).toList();

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        elevation: 0,
        leading: const Icon(Icons.arrow_back, color: AppColors.white),
        actionsPadding: EdgeInsets.symmetric(horizontal: 16),
        actions: const [
          Icon(Icons.search, color: AppColors.white),
        ],
      ),
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Top header with date + Add button
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // Selected Date (day + month)
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      
                      Text(
                        DateFormat.yMMM().format(_selectedDate), // Oct 27, 2025
                        style: TextStyle(
                          fontSize: 26,
                          fontWeight: FontWeight.bold,
                          color: AppColors.white.withOpacity(0.8),
                        ),
                      ),
                    ],
                  ),
        
                  // Add Task button
                  ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primary,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                      padding: const EdgeInsets.symmetric(
                          horizontal: 14, vertical: 14),
                    ),
                    onPressed: () async {
                      await Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) =>
                              AddTask(preselectedDate: _selectedDate),
                        ),
                      );
                    },
                    icon: const Icon(Icons.add, size: 18, color: Colors.white),
                    label: const Text(
                      "Add Task",
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
                ],
              ),
            ),
        
            // Week Selector
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8),
              child: WeekSelector(
                selectedDate: _selectedDate,
                onDateSelected: (date) {
                  setState(() {
                    _selectedDate = date;
                  });
                },
              ),
            ),
        
            const SizedBox(height: 16),

            Padding(
              padding: const EdgeInsets.fromLTRB(24, 34, 24, 0),
              child: Text("Tasks", style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: AppColors.white.withOpacity(0.8),
              ),
            ),
            ),
            const SizedBox(height: 16),
        
            // Task list for selected date
            Expanded(
              child: tasksForDay.isEmpty
                  ? Center(
                      child: Text(
                        "No tasks for this day",
                        style: TextStyle(
                          color: AppColors.white.withOpacity(0.7),
                          fontSize: 16,
                        ),
                      ),
                    )
                  : ListView.separated(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 16),
                      itemCount: tasksForDay.length,
                      separatorBuilder: (_, __) => const SizedBox(height: 14),
                      itemBuilder: (context, idx) {
                        final task = tasksForDay[idx];
                        return Dismissible(
                          key: ValueKey(task.title + task.date.toString()),
                          direction: DismissDirection.endToStart,
                          background: Container(
                            padding:
                                const EdgeInsets.symmetric(horizontal: 20),
                            alignment: Alignment.centerRight,
                            decoration: BoxDecoration(
                              color: Colors.red.shade400,
                              borderRadius: BorderRadius.circular(16),
                            ),
                            child: const Icon(Icons.delete,
                                color: Colors.white, size: 28),
                          ),
                          onDismissed: (_) {
                            Provider.of<TaskProvider>(context, listen: false)
                                .removeTask(task);
                          },
                          child: TaskTile(task: task, big: true),
                        );
                      },
                    ),
            ),
          ],
        
        ),
      ),
    );
  }
}
