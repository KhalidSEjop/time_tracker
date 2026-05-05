import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/project.dart';
import '../providers/time_entry_provider.dart';

class AddProjectDialog extends StatelessWidget {
  const AddProjectDialog({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final controller = TextEditingController();

    return AlertDialog(
      title: const Text('إضافة مشروع جديد'),
      content: TextField(
        controller: controller,
        decoration: const InputDecoration(
          hintText: 'أدخل اسم المشروع هنا',
          border: OutlineInputBorder(),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('إلغاء'),
        ),
        ElevatedButton(
          onPressed: () {
            if (controller.text.isNotEmpty) {
              final newProject = Project(
                id: DateTime.now().toString(),
                name: controller.text,
              );
              // استدعاء العقل المدبر لإضافة المشروع
              Provider.of<TimeEntryProvider>(context, listen: false).addProject(newProject);
              Navigator.pop(context);
            }
          },
          child: const Text('حفظ المشروع'),
        ),
      ],
    );
  }
}