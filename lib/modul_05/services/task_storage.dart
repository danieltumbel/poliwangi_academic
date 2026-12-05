// lib/services/task_storage.dart
import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/task.dart';

class TaskStorage {
  final Duration tunda;

  const TaskStorage({this.tunda = Duration.zero});

  static const String _key = 'daftar_tugas';

  // Membaca semua data tugas dari SharedPreferences
  Future<List<Task>> ambilSemuaTugas() async {
    if (tunda != Duration.zero) {
      await Future.delayed(tunda);
    }
    
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    final String? dataString = prefs.getString(_key);
    
    if (dataString == null) return [];
    
    final List<dynamic> dataJson = jsonDecode(dataString);
    return dataJson.map((item) => Task.fromMap(item)).toList();
  }

  // Menyimpan daftar tugas ke SharedPreferences
  Future<bool> simpanSemuaTugas(List<Task> daftarTugas) async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    final List<Map<String, dynamic>> dataJson = daftarTugas.map((t) => t.toMap()).toList();
    return await prefs.setString(_key, jsonEncode(dataJson));
  }
}
