import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import '../providers/time_entry_provider.dart';
import '../models/time_entry.dart';

class AddTimeEntryScreen extends StatefulWidget {
  const AddTimeEntryScreen({Key? key}) : super(key: key);

  @override
  // ignore: library_private_types_in_public_api
  _AddTimeEntryScreenState createState() => _AddTimeEntryScreenState();
}

class _AddTimeEntryScreenState extends State<AddTimeEntryScreen> {
  final _formKey = GlobalKey<FormState>();
  String? _selectedProjectId;
  String? _selectedTaskId;
  double _totalTime = 0;
  DateTime _selectedDate = DateTime.now();
  final _notesController = TextEditingController();

  void _saveForm() {
    if (_formKey.currentState!.validate()) {
      _formKey.currentState!.save();
      
      final newEntry = TimeEntry(
        id: DateTime.now().toString(), // معرف فريد بسيط
        projectId: _selectedProjectId!,
        taskId: _selectedTaskId!,
        totalTime: _totalTime,
        date: _selectedDate,
        notes: _notesController.text,
      );

      // إضافة الإدخال عبر العقل المدبر
      Provider.of<TimeEntryProvider>(context, listen: false).addTimeEntry(newEntry);
      
      Navigator.pop(context); // العودة للشاشة السابقة بعد الحفظ
    }
  }

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<TimeEntryProvider>(context); //

    return Scaffold(
      appBar: AppBar(title: const Text('إضافة وقت جديد')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              // اختيار المشروع
              DropdownButtonFormField<String>(
                decoration: const InputDecoration(labelText: 'اختر المشروع'),
                items: provider.projects.map((p) {
                  return DropdownMenuItem(value: p.id, child: Text(p.name));
                }).toList(),
                onChanged: (val) => setState(() => _selectedProjectId = val),
                validator: (val) => val == null ? 'يرجى اختيار مشروع' : null,
              ),
              const SizedBox(height: 10),
              // اختيار المهمة
              DropdownButtonFormField<String>(
                decoration: const InputDecoration(labelText: 'اختر المهمة'),
                items: provider.tasks.map((t) {
                  return DropdownMenuItem(value: t.id, child: Text(t.name));
                }).toList(),
                onChanged: (val) => setState(() => _selectedTaskId = val),
                validator: (val) => val == null ? 'يرجى اختيار مهمة' : null,
              ),
              const SizedBox(height: 10),
              // إدخال الوقت
              TextFormField(
                decoration: const InputDecoration(labelText: 'إجمالي الوقت (بالساعات)'),
                keyboardType: TextInputType.number,
                onSaved: (val) => _totalTime = double.parse(val!),
                validator: (val) => (val == null || double.tryParse(val) == null) ? 'أدخل رقماً صحيحاً' : null,
              ),
              const SizedBox(height: 10),
              // ملاحظات
              TextFormField(
                controller: _notesController,
                decoration: const InputDecoration(labelText: 'ملاحظات'),
                maxLines: 3,
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: _saveForm,
                child: const Text('حفظ الإدخال'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}