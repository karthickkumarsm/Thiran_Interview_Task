import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import '../../model/task.dart';
import '../../data/task_provider.dart';
import '../../theme/app_colors.dart';

class AddTask extends StatefulWidget {
  final DateTime preselectedDate;
  const AddTask({super.key, required this.preselectedDate});

  @override
  State<AddTask> createState() => _AddTaskState();
}

class _AddTaskState extends State<AddTask> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _descController = TextEditingController();

  late DateTime date;
  TimeOfDay startTime = const TimeOfDay(hour: 9, minute: 0);
  TimeOfDay endTime = const TimeOfDay(hour: 10, minute: 0);
  String category = "Meeting";

  final categories = [
    "Meeting",
    "Marketing",
    "Production",
    "Study",
    "Personal",
    "Design"
  ];

  @override
  void initState() {
    super.initState();
    date = widget.preselectedDate;
  }

  Widget smallLabel(String text, {Color color = Colors.white}) {
    return Padding(
      padding: const EdgeInsets.only(top: 16, bottom: 6),
      child: Text(
        text,
        style: TextStyle(
          color: color.withOpacity(0.9),
          fontSize: 13,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }

  Widget lineInputField({
    String? hint,
    String? initial,
    VoidCallback? onTap,
    Color textColor = Colors.white,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.only(bottom: 4),
        decoration: BoxDecoration(
          border: Border(
            bottom: BorderSide(color: textColor.withOpacity(0.7), width: 1),
          ),
        ),
        child: Text(
          initial ?? hint ?? "",
          style: TextStyle(color: textColor, fontSize: 15),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primary, // top fully purple
      appBar:  AppBar(
        backgroundColor: AppColors.primary,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppColors.textOnDark),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        title: const Text(
          "Create New Task",
          style: TextStyle(color: AppColors.textOnDark, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        actionsPadding: EdgeInsets.symmetric(horizontal: 16),
        actions: const [
          Icon(Icons.search, color: AppColors.textOnDark),
        ],
      ),
      body: Column(
        children: [
          // Purple header
          Container(
            width: double.infinity,
            padding: const EdgeInsets.fromLTRB(20, 20, 20, 30),
            color: AppColors.primary,
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "Create New Task",
                    style: TextStyle(
                      color: AppColors.textOnDark,
                      fontWeight: FontWeight.bold,
                      fontSize: 22,
                    ),
                  ),

                  smallLabel("Title"),
                  TextFormField(
                    controller: _titleController,
                    style: const TextStyle(color: AppColors.textOnDark),
                    decoration: const InputDecoration(
                      hintText: "Enter task title",
                      hintStyle: TextStyle(color: AppColors.accent),
                      border: UnderlineInputBorder(
                        borderSide: BorderSide(color: AppColors.textOnDark, width: 1),
                      ),
                      enabledBorder: UnderlineInputBorder(
                        borderSide: BorderSide(color: AppColors.textOnDark, width: 1),
                      ),
                      focusedBorder: UnderlineInputBorder(
                        borderSide: BorderSide(color: AppColors.textOnDark, width: 2),
                      ),
                    ),
                    validator: (val) =>
                        val == null || val.isEmpty ? "Enter a title" : null,
                  ),

                  smallLabel("Date"),
                  lineInputField(
                    initial: DateFormat.yMMMMd().format(date),
                    onTap: () async {
                      final picked = await showDatePicker(
                        context: context,
                        initialDate: date,
                        firstDate: DateTime(2020),
                        lastDate: DateTime(2100),
                      );
                      if (picked != null) setState(() => date = picked);
                    },
                  ),
                ],
              ),
            ),
          ),

          // White body with curved top
          Expanded(
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(40),
                  topRight: Radius.circular(40),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  smallLabel("Time", color: Colors.grey),
                  Row(
                    children: [
                      Expanded(
                        child: lineInputField(
                          initial: startTime.format(context),
                          onTap: () async {
                            final picked = await showTimePicker(
                              context: context,
                              initialTime: startTime,
                            );
                            if (picked != null) setState(() => startTime = picked);
                          },
                          textColor: Colors.black,
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: lineInputField(
                          initial: endTime.format(context),
                          onTap: () async {
                            final picked = await showTimePicker(
                              context: context,
                              initialTime: endTime,
                            );
                            if (picked != null) setState(() => endTime = picked);
                          },
                          textColor: Colors.black,
                        ),
                      ),
                    ],
                  ),

                  smallLabel("Description", color: Colors.grey),
                  TextFormField(
                    controller: _descController,
                    style: const TextStyle(color: Colors.black),
                    maxLines: 2,
                    decoration: const InputDecoration(
                      hintText: "Enter description",
                      hintStyle: TextStyle(color: Colors.grey),
                      border: UnderlineInputBorder(
                        borderSide: BorderSide(color: Colors.grey, width: 1),
                      ),
                      enabledBorder: UnderlineInputBorder(
                        borderSide: BorderSide(color: Colors.grey, width: 1),
                      ),
                      focusedBorder: UnderlineInputBorder(
                        borderSide: BorderSide(color: Colors.grey, width: 2),
                      ),
                    ),
                  ),

                  const SizedBox(height: 20),

                  const Text(
                    "Category",
                    style: TextStyle(
                      color: Colors.black87,
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Wrap(
                    spacing: 10,
                    runSpacing: 10,
                    children: categories.map((cat) {
                      final isSelected = category == cat;
                      return ChoiceChip(
                        label: Text(
                          cat,
                          style: TextStyle(
                            color: isSelected ? Colors.white : Colors.black87,
                          ),
                        ),
                        selected: isSelected,
                        selectedColor: AppColors.primary,
                        backgroundColor: Colors.grey[300]!,
                        onSelected: (_) {
                          setState(() {
                            category = cat;
                          });
                        },
                      );
                    }).toList(),
                  ),

                  const Spacer(),

                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primary,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30),
                        ),
                        padding: const EdgeInsets.symmetric(vertical: 16),
                      ),
                      onPressed: () {
                        if (_formKey.currentState!.validate()) {
                          final newTask = Task(
                            title: _titleController.text.trim(),
                            date: date,
                            startTime: DateTime(
                              date.year,
                              date.month,
                              date.day,
                              startTime.hour,
                              startTime.minute,
                            ),
                            endTime: DateTime(
                              date.year,
                              date.month,
                              date.day,
                              endTime.hour,
                              endTime.minute,
                            ),
                            description: _descController.text.trim().isEmpty
                                ? null
                                : _descController.text.trim(),
                            category: category,
                          );

                          Provider.of<TaskProvider>(context, listen: false)
                              .addTask(newTask);

                          Navigator.pop(context);
                        }
                      },
                      child: const Text(
                        "Create Task",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
