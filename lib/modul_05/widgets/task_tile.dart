// lib/widgets/task_tile.dart
import 'package:flutter/material.dart';
import '../models/task.dart';

class TaskTile extends StatelessWidget {
  final Task task;
  final ValueChanged<Task> onToggle;

  const TaskTile({super.key, required this.task, required this.onToggle});

  @override
  Widget build(BuildContext context) {
    // Membaca dan memformat tanggal menggunakan fungsi statis dari class Task
    final DateTime? tanggal = Task.bacaTanggal(task);
    final String formatTanggal = tanggal != null
        ? "${tanggal.day}/${tanggal.month}/${tanggal.year}"
        : "-";

    return Card(
      color: const Color(
        0xFF1A2333,
      ), // Menyesuaikan dengan latar belakang kotak di gambar target
      margin: const EdgeInsets.symmetric(vertical: 6, horizontal: 4),
      child: ListTile(
        leading: Checkbox(
          value: task.isCompleted,
          activeColor:
              Colors.green, // Warna hijau saat dicentang seperti target hasil
          onChanged: (_) =>
              onToggle(task), // Memicu fungsi tulis perubahan otomatis
        ),
        title: Text(
          task.title,
          style: TextStyle(
            color: Colors.white,
            // Jika tugas selesai, beri efek coret (line-through)
            decoration: task.isCompleted ? TextDecoration.lineThrough : null,
            decorationColor: Colors.white,
          ),
        ),
        subtitle: Padding(
          padding: const EdgeInsets.only(top: 4.0),
          child: Row(
            children: <Widget>[
              // Menampilkan tingkat prioritas / matkul dari field course
              Text(
                task.course,
                style: TextStyle(
                  color: _dapatkanWarnaPrioritas(task.course),
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(width: 12),
              // Menampilkan tanggal pembuatan tugas
              Text(
                formatTanggal,
                style: const TextStyle(color: Colors.grey, fontSize: 12),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Fungsi pembantu untuk mewarnai teks sesuai tingkat prioritas pada mockup
  Color _dapatkanWarnaPrioritas(String prioritas) {
    switch (prioritas.toLowerCase()) {
      case 'tinggi':
        return Colors.redAccent;
      case 'sedang':
        return Colors.blueAccent;
      case 'rendah':
        return Colors.amber;
      default:
        return Colors.grey;
    }
  }
}
