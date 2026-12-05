// lib/widgets/task_tile.dart
import 'package:flutter/material.dart';
import '../models/task.dart';

class TaskTile extends StatelessWidget {
  final Task task;
  final ValueChanged<Task> onToggle;

  const TaskTile({
    super.key,
    required this.task,
    required this.onToggle,
  });

  @override
  Widget build(BuildContext context) {
    final DateTime? tanggal = Task.bacaTanggal(task);
    final String formatTanggal = tanggal != null 
        ? "${tanggal.day}/${tanggal.month}/${tanggal.year}" 
        : "-";

    return ListTile(
      title: Text(
        task.title,
        style: TextStyle(
          decoration: task.isCompleted ? TextDecoration.lineThrough : null,
        ),
      ),
      subtitle: Row(
        children: <Widget>[
          Text(task.id),
          const SizedBox(width: 8),
          Text(task.course),
          const SizedBox(width: 8),
          Text("($formatTanggal)"),
        ],
      ),
      trailing: Checkbox(
        value: task.isCompleted,
        onChanged: (_) => onToggle(task),
      ),
    );
  }
}
