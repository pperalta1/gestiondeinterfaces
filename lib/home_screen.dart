import 'package:flutter/material.dart';
import 'add_task_screen.dart';
import 'task_detail_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Mis Tareas')),
      body: ListView.builder(
        itemCount: 5, // temporal
        itemBuilder: (context, index) {
          return ListTile(
            title: Text('Tarea ${index + 1}'),
            subtitle: const Text('Descripción breve'),
            trailing: const Icon(Icons.check_box_outline_blank),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const TaskDetailScreen()),
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const AddTaskScreen()),
          );
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
