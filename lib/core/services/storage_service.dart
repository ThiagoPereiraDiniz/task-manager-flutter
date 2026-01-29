import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../../features/todo/models/todo_model.dart';

class StorageService {
  static const _key = 'todos';

  static Future<void> save(List<TodoModel> todos) async {
    final prefs = await SharedPreferences.getInstance();
    final jsonList = todos.map((t) => t.toJson()).toList();
    await prefs.setString(_key, jsonEncode(jsonList));
  }

  static Future<List<TodoModel>> load() async {
    final prefs = await SharedPreferences.getInstance();
    final data = prefs.getString(_key);
    if (data == null) return [];
    final list = jsonDecode(data) as List;
    return list.map((e) => TodoModel.fromJson(e)).toList();
  }
}
