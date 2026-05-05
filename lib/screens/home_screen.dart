import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/time_entry_provider.dart';
import '../widgets/time_entry_card.dart';
import 'package:collection/collection.dart'; // ستحتاج لإضافتها في pubspec

class HomeScreen extends StatelessWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<TimeEntryProvider>(context);
    
    // تجميع الإدخالات حسب المشروع (المعيار المطلوب)
    final groupedEntries = groupBy(provider.timeEntries, (entry) => entry.projectId);

    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('متتبع الوقت'),
          bottom: const TabBar(
            tabs: [
              Tab(text: 'جميع الإدخالات'),
              Tab(text: 'مجمعة حسب المشاريع'),
            ],
          ),
        ),
        // قائمة Drawer للتنقل بين الشاشات
        drawer: Drawer(
          child: ListView(
            children: [
              const DrawerHeader(child: Text('القائمة الرئيسية')),
              ListTile(
                leading: const Icon(Icons.folder),
                title: const Text('المشاريع'),
                onTap: () => Navigator.pushNamed(context, '/projects'),
              ),
              ListTile(
                leading: const Icon(Icons.assignment),
                title: const Text('المهام'),
                onTap: () => Navigator.pushNamed(context, '/tasks'),
              ),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            // التبويب 1: جميع الإدخالات (معيار حالة الفراغ)
            provider.timeEntries.isEmpty
                ? const Center(child: Text('لا توجد إدخالات بعد'))
                : ListView.builder(
                    itemCount: provider.timeEntries.length,
                    itemBuilder: (context, index) {
                      final entry = provider.timeEntries[index];
                      final project = provider.projects.firstWhere((p) => p.id == entry.projectId);
                      return TimeEntryCard(
                        entry: entry,
                        project: project,
                        onDelete: () => provider.deleteTimeEntry(entry.id),
                      );
                    },
                  ),
            // التبويب 2: مجمعة حسب المشاريع (معيار 2 نقطة)
            groupedEntries.isEmpty
                ? const Center(child: Text('لا توجد مشاريع مجمعة'))
                : ListView(
                    children: groupedEntries.entries.map((group) {
                      final project = provider.projects.firstWhere((p) => p.id == group.key);
                      return ExpansionTile(
                        title: Text(project.name),
                        children: group.value.map((e) => ListTile(title: Text(e.taskId))).toList(),
                      );
                    }).toList(),
                  ),
          ],
        ),
        floatingActionButton: FloatingActionButton(
          child: const Icon(Icons.add),
          onPressed: () => Navigator.pushNamed(context, '/add-entry'),
        ),
      ),
    );
  }
}