import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

class Task {
  final String id;
  final String title;
  final bool isDone;

  Task({required this.id, required this.title, this.isDone = false});

  Map<String, dynamic> toJson() => {'id': id, 'title': title, 'isDone': isDone};

  factory Task.fromJson(Map<String, dynamic> json) => Task(
        id: json['id'],
        title: json['title'],
        isDone: json['isDone'],
      );
}

class TaskService {
  Future<String> _getTasksKey() async {
    final prefs = await SharedPreferences.getInstance();
    final userData = prefs.getString('user_data') ?? '';
    final email = userData.split(':').first;
    return 'tasks_$email';
  }

  Future<List<Task>> getTasks() async {
    final prefs = await SharedPreferences.getInstance();
    final key = await _getTasksKey();
    final String? tasksJson = prefs.getString(key);
    if (tasksJson == null) return [];
    final List<dynamic> decoded = jsonDecode(tasksJson);
    return decoded.map((item) => Task.fromJson(item)).toList();
  }

  Future<void> saveTasks(List<Task> tasks) async {
    final prefs = await SharedPreferences.getInstance();
    final key = await _getTasksKey();
    final String encoded = jsonEncode(tasks.map((t) => t.toJson()).toList());
    await prefs.setString(key, encoded);
  }

  Future<void> addTask(String title) async {
    final tasks = await getTasks();
    tasks.add(Task(id: DateTime.now().toString(), title: title));
    await saveTasks(tasks);
  }

  Future<void> toggleTask(String id) async {
    final tasks = await getTasks();
    final index = tasks.indexWhere((t) => t.id == id);
    if (index != -1) {
      tasks[index] = Task(
        id: tasks[index].id,
        title: tasks[index].title,
        isDone: !tasks[index].isDone,
      );
      await saveTasks(tasks);
    }
  }

  Future<void> deleteTask(String id) async {
    final tasks = await getTasks();
    tasks.removeWhere((t) => t.id == id);
    await saveTasks(tasks);
  }
}
