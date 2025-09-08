import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/task.dart';
import 'package:uuid/uuid.dart';

class TaskProvider extends ChangeNotifier {
  final List<Task> _tasks = [];
  final _storageKey = 'lista_tareas_v1';
  final _uuid = Uuid(); // ya no const, compatible con web

  List<Task> get tasks => List.unmodifiable(_tasks);

  Future<void> loadTasks() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final raw = prefs.getString(_storageKey);
      if (raw != null) {
        final List<dynamic> arr = jsonDecode(raw);
        _tasks
          ..clear()
          ..addAll(arr.map((e) => Task.fromJson(e as Map<String, dynamic>)));
        notifyListeners();
      }
    } catch (e) {
      if (kDebugMode) print('Error cargando tareas: $e');
    }
  }

  Future<void> _save() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = jsonEncode(_tasks.map((t) => t.toJson()).toList());
    await prefs.setString(_storageKey, raw);
  }

  Future<void> addTask(String title, String description) async {
    final task = Task(id: _uuid.v4(), title: title, description: description);
    _tasks.insert(0, task);
    notifyListeners();
    await _save();
  }

  Future<void> removeTaskAt(int index) async {
    if (index < 0 || index >= _tasks.length) return;
    _tasks.removeAt(index);
    notifyListeners();
    await _save();
  }

  Future<void> toggleCompleted(String id) async {
    final idx = _tasks.indexWhere((t) => t.id == id);
    if (idx == -1) return;
    _tasks[idx].completed = !_tasks[idx].completed;
    notifyListeners();
    await _save();
  }
}
