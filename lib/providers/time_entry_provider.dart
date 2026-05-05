import 'package:flutter/material.dart';
import 'dart:convert'; 
import 'package:localstorage/localstorage.dart';
import '../models/project.dart';
import '../models/task.dart';
import '../models/time_entry.dart';

class TimeEntryProvider with ChangeNotifier {
  final LocalStorage storage;

  List<Project> _projects = [];
  List<Task> _tasks = [];
  List<TimeEntry> _timeEntries = [];

  List<Project> get projects => _projects;
  List<Task> get tasks => _tasks;
  List<TimeEntry> get timeEntries => _timeEntries;

  TimeEntryProvider(this.storage) {
    _loadDataFromStorage();
  }

  void _loadDataFromStorage() {
    // 1. استرجاع المشاريع
    var storedProjects = storage.getItem('projects');
    if (storedProjects != null) {
      // تصحيح: يجب فك التشفير لأننا حفظناه كـ String
      var decodedData = storedProjects is String ? jsonDecode(storedProjects) : storedProjects;
      _projects = List<Project>.from(
        (decodedData as List).map((item) => Project.fromJson(item))
      );
    }

    // 2. استرجاع المهام
    var storedTasks = storage.getItem('tasks');
    if (storedTasks != null) {
      var decodedData = storedTasks is String ? jsonDecode(storedTasks) : storedTasks;
      _tasks = List<Task>.from(
        (decodedData as List).map((item) => Task.fromJson(item))
      );
    }

    // 3. استرجاع إدخالات الوقت
    var storedEntries = storage.getItem('timeEntries');
    if (storedEntries != null) {
      var decodedData = storedEntries is String ? jsonDecode(storedEntries) : storedEntries;
      _timeEntries = List<TimeEntry>.from(
        (decodedData as List).map((item) => TimeEntry.fromJson(item))
      );
    }

    notifyListeners();
  }

  void _saveProjectsToStorage() {
    storage.setItem('projects', jsonEncode(_projects.map((e) => e.toJson()).toList()));
  }

  void _saveTasksToStorage() {
    storage.setItem('tasks', jsonEncode(_tasks.map((e) => e.toJson()).toList()));
  }

  void _saveTimeEntriesToStorage() {
    storage.setItem('timeEntries', jsonEncode(_timeEntries.map((e) => e.toJson()).toList()));
  }

  void addProject(Project project) {
    _projects.add(project);
    _saveProjectsToStorage();
    notifyListeners();
  }

  void addTask(Task task) {
    _tasks.add(task);
    _saveTasksToStorage();
    notifyListeners();
  }

  void addTimeEntry(TimeEntry entry) {
    _timeEntries.add(entry);
    _saveTimeEntriesToStorage();
    notifyListeners();
  }

  void deleteProject(String id) {
    _projects.removeWhere((p) => p.id == id);
    _saveProjectsToStorage();
    notifyListeners();
  }

  void deleteTask(String id) {
    _tasks.removeWhere((t) => t.id == id);
    _saveTasksToStorage();
    notifyListeners();
  }

  void deleteTimeEntry(String id) {
    _timeEntries.removeWhere((e) => e.id == id);
    _saveTimeEntriesToStorage();
    notifyListeners();
  }
}