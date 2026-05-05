import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/time_entry_provider.dart';
import '../models/project.dart';

class ProjectManagementScreen extends StatelessWidget {
  const ProjectManagementScreen({Key? key}) : super(key: key);

  void _showAddProjectDialog(BuildContext context) {
    final controller = TextEditingController();
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('إضافة مشروع جديد'),
        content: TextField(
          controller: controller,
          decoration: const InputDecoration(hintText: 'اسم المشروع'),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('إلغاء')),
          ElevatedButton(
            onPressed: () {
              if (controller.text.isNotEmpty) {
                final newProject = Project(
                  id: DateTime.now().toString(),
                  name: controller.text,
                );
                Provider.of<TimeEntryProvider>(context, listen: false).addProject(newProject);
                Navigator.pop(context);
              }
            },
            child: const Text('إضافة'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<TimeEntryProvider>(context);

    return Scaffold(
      appBar: AppBar(title: const Text('إدارة المشاريع')),
      body: ListView.builder(
        itemCount: provider.projects.length,
        itemBuilder: (context, index) {
          final project = provider.projects[index];
          return ListTile(
            leading: const Icon(Icons.folder),
            title: Text(project.name),
            trailing: IconButton(
              icon: const Icon(Icons.delete, color: Colors.red),
              onPressed: () => provider.deleteProject(project.id),
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showAddProjectDialog(context),
        child: const Icon(Icons.add),
      ),
    );
  }
}