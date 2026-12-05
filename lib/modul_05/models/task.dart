// lib/models/task.dart

class Task {
  final String id;
  final String title;
  final String course;
  final String createdAt;
  final bool isCompleted;

  Task({
    required this.id,
    required this.title,
    required this.course,
    required this.createdAt,
    this.isCompleted = false,
  });

  // Tambahan dari file instruksi
  static DateTime? bacaTanggal(Task t) {
    final DateTime? tanggal = DateTime.tryParse(t.createdAt);
    return tanggal;
  }

  // Mengubah objek Task ke Map (untuk disimpan ke SharedPreferences)
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'course': course,
      'createdAt': createdAt,
      'isCompleted': isCompleted ? 1 : 0,
    };
  }

  // Membuat objek Task dari Map (saat membaca dari SharedPreferences)
  factory Task.fromMap(Map<String, dynamic> map) {
    return Task(
      id: map['id'] ?? '',
      title: map['title'] ?? '',
      course: map['course'] ?? '',
      createdAt: map['createdAt'] ?? '',
      isCompleted: map['isCompleted'] == 1,
    );
  }

  // Menyalin objek dengan beberapa perubahan nilai
  Task copyWith({bool? isCompleted}) {
    return Task(
      id: id,
      title: title,
      course: course,
      createdAt: createdAt,
      isCompleted: isCompleted ?? this.isCompleted,
    );
  }
}
