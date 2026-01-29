import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../controllers/todo_provider.dart';
import '../widgets/todo_tile.dart';
import 'package:todo_app/core/pages/settings_page.dart';

class TodoPage extends StatefulWidget {
  final VoidCallback onToggleTheme;

  const TodoPage({super.key, required this.onToggleTheme});

  @override
  State<TodoPage> createState() => _TodoPageState();
}

class _TodoPageState extends State<TodoPage> {
  @override
  void initState() {
    super.initState();
    context.read<TodoProvider>().loadTodos();
  }

  void _showAddDialog() {
    final controller = TextEditingController();
    TimeOfDay? selectedTime;

    showDialog(
      context: context,
      builder: (_) => StatefulBuilder(
        builder: (context, setStateDialog) {
          return AlertDialog(
            title: const Text('Nova tarefa'),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(controller: controller),
                const SizedBox(height: 12),
                OutlinedButton.icon(
                  icon: const Icon(Icons.access_time),
                  label: Text(
                    selectedTime == null
                        ? 'Selecionar horário'
                        : selectedTime!.format(context),
                  ),
                  onPressed: () async {
                    final time = await showTimePicker(
                      context: context,
                      initialTime: TimeOfDay.now(),
                    );
                    if (time != null) {
                      setStateDialog(() => selectedTime = time);
                    }
                  },
                ),
              ],
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('Cancelar'),
              ),
              ElevatedButton(
                onPressed: () {
                  if (controller.text.trim().isEmpty) return;

                  DateTime? scheduledAt;
                  if (selectedTime != null) {
                    final now = DateTime.now();
                    scheduledAt = DateTime(
                      now.year,
                      now.month,
                      now.day,
                      selectedTime!.hour,
                      selectedTime!.minute,
                    );
                  }

                  context.read<TodoProvider>().addTodo(
                    controller.text.trim(),
                    scheduledAt: scheduledAt,
                  );

                  Navigator.pop(context);
                },
                child: const Text('Adicionar'),
              ),
            ],
          );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<TodoProvider>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Minhas Tarefas'),
        actions: [
          IconButton(
            icon: const Icon(Icons.settings),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) =>
                      SettingsPage(onToggleTheme: widget.onToggleTheme),
                ),
              );
            },
          ),
          IconButton(
            icon: const Icon(Icons.dark_mode),
            onPressed: widget.onToggleTheme,
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _showAddDialog,
        child: const Icon(Icons.add),
      ),
      body: provider.todos.isEmpty
          ? const Center(child: Text('Nenhuma tarefa ainda 😴'))
          : ListView.builder(
              itemCount: provider.todos.length,
              itemBuilder: (_, index) {
                final todo = provider.todos[index];
                return TodoTile(
                  todo: todo,
                  onToggle: () => provider.toggleTodo(todo),
                  onDelete: () => provider.removeTodo(todo),
                );
              },
            ),
    );
  }
}
