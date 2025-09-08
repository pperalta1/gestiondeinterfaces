import 'package:flutter/material.dart';
import '../models/task.dart';
import '../providers/task_provider.dart';
import 'package:provider/provider.dart';

class TaskDetailScreen extends StatelessWidget {
  final Task? task;

  const TaskDetailScreen({super.key, this.task});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<TaskProvider>(context, listen: false);

    // Si no hay tarea, mostramos un mensaje
    if (task == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Detalles de la Tarea')),
        body: const Center(child: Text('No se encontró la tarea.')),
      );
    }

    // Aquí task ya no es null
    final currentTask = task!;

    return Scaffold(
      appBar: AppBar(title: const Text('Detalles de la Tarea')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              currentTask.title,
              style:
                  const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            Text(currentTask.description.isNotEmpty
                ? currentTask.description
                : 'Sin descripción'),
            const SizedBox(height: 20),
            CheckboxListTile(
              value: currentTask.completed,
              onChanged: (value) {
                provider.toggleCompleted(currentTask.id);
              },
              title: const Text('Completada'),
            ),
          ],
        ),
      ),
    );
  }
}
