
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/task_provider.dart';
import 'add_task_screen.dart';
import 'task_detail_screen.dart';
import '../models/task.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final GlobalKey<AnimatedListState> _listKey = GlobalKey<AnimatedListState>();

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<TaskProvider>(context);
    final tasks = provider.tasks;
    return Scaffold(
      appBar: AppBar(title: const Text('Mis Tareas')),
      body: tasks.isEmpty
          ? const Center(child: Text('No hay tareas. Usa + para añadir una.'))
          : AnimatedList(
              key: _listKey,
              initialItemCount: tasks.length,
              itemBuilder: (context, index, animation) {
                final Task task = tasks[index];
                return SizeTransition(
                  sizeFactor: animation,
                  child: ListTile(
                    title: Text(task.title, style: TextStyle(decoration: task.completed ? TextDecoration.lineThrough : null)),
                    subtitle: task.description.isNotEmpty ? Text(task.description) : null,
                    leading: Checkbox(
                      value: task.completed,
                      onChanged: (_) => provider.toggleCompleted(task.id),
                    ),
                    trailing: IconButton(
                      icon: const Icon(Icons.delete),
                      onPressed: () async {
                        final removedTitle = task.title;
                        await provider.removeTaskAt(index);
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text('Tarea "\$removedTitle" eliminada')),
                        );
                        // AnimatedList removal handled by rebuild (simpler approach)
                      },
                    ),
                    onTap: () {
                      Navigator.push(context, MaterialPageRoute(builder: (_) => TaskDetailScreen(task: task)));
                    },
                  ),
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          final result = await Navigator.push(context, MaterialPageRoute(builder: (_) => const AddTaskScreen()));
          if (result == true) {
            // For simplicity we reload tasks to get the new item and let AnimatedList reflect it on rebuild.
            await provider.loadTasks();
            setState(() {});
          }
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
