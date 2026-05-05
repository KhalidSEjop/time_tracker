import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/time_entry_provider.dart';
import '../models/task.dart';

class TaskManagementScreen extends StatelessWidget {
  const TaskManagementScreen({Key? key}) : super(key: key);

  void _showAddTaskDialog(BuildContext context) {
    final controller = TextEditingController();
    String? selectedProjectId;
    
    showDialog(
      context: context,
      builder: (context) {
        final provider = Provider.of<TimeEntryProvider>(context);
        return AlertDialog(
          title: const Text('إضافة مهمة جديدة'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              DropdownButtonFormField<String>(
                decoration: const InputDecoration(labelText: 'اختر المشروع'),
                items: provider.projects.map((p) => DropdownMenuItem(value: p.id, child: Text(p.name))).toList(),
                onChanged: (val) => selectedProjectId = val,
              ),
              TextField(
                controller: controller,
                decoration: const InputDecoration(hintText: 'اسم المهمة'),
              ),
            ],
          ),
          actions: [
            TextButton(onPressed: () => Navigator.pop(context), child: const Text('إلغاء')),
            ElevatedButton(
              onPressed: () {
                if (controller.text.isNotEmpty && selectedProjectId != null) {
                  final newTask = Task(
                    id: DateTime.now().toString(),
                    name: controller.text,
                    projectId: selectedProjectId!,
                  );
                  Provider.of<TimeEntryProvider>(context, listen: false).addTask(newTask);
                  Navigator.pop(context);
                }
              },
              child: const Text('إضافة'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<TimeEntryProvider>(context);

    return Scaffold(
      appBar: AppBar(title: const Text('إدارة المهام')),
      body: ListView.builder(
        itemCount: provider.tasks.length,
        itemBuilder: (context, index) {
          final task = provider.tasks[index];
          // البحث عن اسم المشروع المرتبط
          final projectName = provider.projects.any((p) => p.id == task.projectId)
              ? provider.projects.firstWhere((p) => p.id == task.projectId).name
              : 'مشروع غير معروف';

          return ListTile(
            leading: const Icon(Icons.assignment),
            title: Text(task.name),
            subtitle: Text('المشروع: $projectName'),
            trailing: IconButton(
              icon: const Icon(Icons.delete, color: Colors.red),
              onPressed: () => provider.deleteTask(task.id),
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showAddTaskDialog(context),
        child: const Icon(Icons.add),
      ),
    );
  }
}