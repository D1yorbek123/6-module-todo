import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:path_provider/path_provider.dart';

import '../models/task.dart';

class TaskViewModel extends ChangeNotifier {
  List<Task> _tasks = [];

  List<Task> get tasks => _tasks;

  // Fayl saqlanadigan papka yo'li
  Future<String> get _localPath async {
    final directory = await getApplicationDocumentsDirectory();
    return directory.path;
  }

  // Vazifalar saqlanadigan fayl
  Future<File> get _localFile async {
    final path = await _localPath;
    return File('$path/tasks.json');
  }

  // Ilova ochilganda vazifalarni xotiradan o'qib olish
  Future<void> loadTasks() async {
    try {
      final file = await _localFile;
      if (await file.exists()) {
        final contents = await file.readAsString();
        final List<dynamic> jsonList = json.decode(contents);
        _tasks = jsonList.map((json) => Task.fromJson(json)).toList();
        notifyListeners();
      }
    } catch (e) {
      debugPrint('Error loading tasks: $e');
    }
  }

  // O'zgarishlarni faylga saqlash
  Future<void> saveTasks() async {
    final file = await _localFile;
    final jsonList = _tasks.map((task) => task.toJson()).toList();
    await file.writeAsString(json.encode(jsonList));
  }

  // Yangi vazifa qo'shish
  Future<void> addTask(
    String title,
    TaskPriority priority,
    DateTime? deadline,
  ) async {
    final task = Task(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      title: title,
      priority: priority,
      deadline: deadline,
      createdAt: DateTime.now(),
    );
    _tasks.add(task);
    await saveTasks();
    notifyListeners();
  }

  // Mavjud vazifani o'zgartirish
  Future<void> updateTask(
    String id,
    String title,
    TaskPriority priority,
    DateTime? deadline,
  ) async {
    final index = _tasks.indexWhere((task) => task.id == id);
    if (index != -1) {
      _tasks[index].title = title;
      _tasks[index].priority = priority;
      _tasks[index].deadline = deadline;
      await saveTasks();
      notifyListeners();
    }
  }

  // Bajarilgan / bajarilmagan holatini almashtirish
  Future<void> toggleDone(String id) async {
    final index = _tasks.indexWhere((task) => task.id == id);
    if (index != -1) {
      _tasks[index].isDone = !_tasks[index].isDone;
      await saveTasks();
      notifyListeners();
    }
  }

  // Vazifani o'chirish
  Future<void> deleteTask(String id) async {
    _tasks.removeWhere((task) => task.id == id);
    await saveTasks();
    notifyListeners();
  }
}
