import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:localstorage/localstorage.dart';
import 'providers/time_entry_provider.dart';
import 'screens/home_screen.dart';
import 'screens/project_management_screen.dart';
import 'screens/task_management_screen.dart';
import 'screens/add_time_entry_screen.dart';

// تم انشاء المشروع بواسطة المهندس خالد خليل العليمي
// نقطة البداية للتطبيق
Future<void> main() async {
  // 1. التأكد من تهيئة إطارات عمل Flutter
  WidgetsFlutterBinding.ensureInitialized();
  await initLocalStorage(); // تهيئة التخزين المحلي قبل تشغيل التطبيق

  // 2. تهيئة مخزن البيانات المحلي وتهيئته للاستخدام
  final storage = localStorage;

  // 3. تشغيل التطبيق مع تمرير المخزن للعقل المدبر
  runApp(
    ChangeNotifierProvider(
      create: (context) => TimeEntryProvider(storage),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'متتبع الوقت ',
      debugShowCheckedModeBanner: false, // إخفاء علامة الـ Debug
      theme: ThemeData(
       primarySwatch: Colors.blue , // هنا  استخدمتوا الألوان الحديثة
        useMaterial3: true, // استخدام التصميم الحديث
      ),
      // الان نحدد المسارات للتنقل بين الشاشات المختلفة في التطبيق
      initialRoute: '/',
      routes: {
        '/': (context) => const HomeScreen(),
        '/projects': (context) => const ProjectManagementScreen(),
        '/tasks': (context) => const TaskManagementScreen(),
        '/add-entry': (context) => const AddTimeEntryScreen(),
      },
    );
  }
}