import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../models/time_entry.dart';
import '../models/project.dart';

class TimeEntryCard extends StatelessWidget {
  final TimeEntry entry;
  final Project project;
  final VoidCallback onDelete;

  const TimeEntryCard({
    Key? key,
    required this.entry,
    required this.project,
    required this.onDelete,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: Colors.blueAccent,
          child: const Icon(Icons.access_time, color: Colors.white),
        ),
        title: Text(
          entry.taskId, // هنا سيظهر اسم المهمة
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('المشروع: ${project.name}'),
            Text('الوقت: ${entry.totalTime} ساعة'),
            Text(
              'التاريخ: ${DateFormat('yyyy-MM-dd').format(entry.date)}',
              style: const TextStyle(fontSize: 12, color: Colors.grey),
            ),
          ],
        ),
        trailing: IconButton(
          icon: const Icon(Icons.delete_outline, color: Colors.red),
          onPressed: onDelete,
        ),
        isThreeLine: true,
      ),
    );
  }
}