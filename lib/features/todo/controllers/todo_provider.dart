import 'package:flutter/material.dart';
import '../models/todo_model.dart';
import '../services/todo_service.dart';
import '../../../core/services/notification_service.dart';

class TodoProvider extends ChangeNotifier {
  final TodoService _service = TodoService();
  final List<TodoModel> _todos = [];

  List<TodoModel> get todos => _todos;

  Future<void> loadTodos() async {
    final loaded = await _service.loadTodos();
    _todos
      ..clear()
      ..addAll(loaded);
    notifyListeners();
  }

  Future<void> addTodo(String title, {DateTime? scheduledAt}) async {
    final todo = TodoModel(
      id: DateTime.now().toIso8601String(),
      title: title,
      scheduledAt: scheduledAt,
    );

    _todos.add(todo);

    if (scheduledAt != null) {
      NotificationService.schedule(
        id: todo.id.hashCode,
        title: 'Lembrete de tarefa',
        body: todo.title,
        scheduledAt: scheduledAt,
      );
    }

    await _service.saveTodos(_todos);
    notifyListeners();
  }

  Future<void> toggleTodo(TodoModel todo) async {
    final index = _todos.indexOf(todo);
    _todos[index] = todo.copyWith(isDone: !todo.isDone);
    await _service.saveTodos(_todos);
    notifyListeners();
  }

  Future<void> removeTodo(TodoModel todo) async {
    _todos.remove(todo);
    await _service.saveTodos(_todos);
    notifyListeners();
  }
}
