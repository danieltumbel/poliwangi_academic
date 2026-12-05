// lib/screens/task_list_screen.dart
import 'package:flutter/material.dart';
import '../models/task.dart';
import '../services/task_storage.dart';
import '../widgets/task_tile.dart';

class TaskListScreen extends StatefulWidget {
  final TaskStorage storage;

  const TaskListScreen({super.key, required this.storage});

  @override
  State<TaskListScreen> createState() => _TaskListScreenState();
}

class _TaskListScreenState extends State<TaskListScreen> {
  List<Task>? _tugas;

  // Inisialisasi storage tanpa ketergantungan pada variabel global yang tidak ada.
  final TaskStorage _storage = const TaskStorage(tunda: Duration.zero);

  @override
  void initState() {
    super.initState();
    _muatTugas();
  }

  // Fungsi pembantu untuk memuat data saat inisialisasi layar
  Future<void> _muatTugas() async {
    try {
      final hasil = await _storage.ambilSemuaTugas();

      // Mengisi data awal dummy jika penyimpanan lokal SharedPreferences masih kosong
      if (hasil.isEmpty) {
        final dataAwal = [
          Task(
            id: '1',
            title: 'Laporan praktikum Modul 04',
            course: 'Sedang',
            createdAt: DateTime.now().toIso8601String(),
            isCompleted: true,
          ),
          Task(
            id: '2',
            title: 'Baca dokumentasi prefs',
            course: 'Tinggi',
            createdAt: DateTime.now().toIso8601String(),
            isCompleted: false,
          ),
          Task(
            id: '3',
            title: 'Siapkan basis data proyek',
            course: 'Rendah',
            createdAt: DateTime.now().toIso8601String(),
            isCompleted: false,
          ),
        ];
        await _storage.simpanSemuaTugas(dataAwal);
        setState(() {
          _tugas = dataAwal;
        });
      } else {
        setState(() {
          _tugas = hasil;
        });
      }
    } catch (e) {
      _pesan(_rapikanPesan(e));
    }
  }

  // Fungsi pembantu untuk mengubah status ceklis (isCompleted) tugas
  Future<void> _ubahStatus(Task taskAktif) async {
    if (_tugas == null) return;

    try {
      final List<Task> listBaru = _tugas!.map((t) {
        if (t.id == taskAktif.id) {
          return t.copyWith(isCompleted: !t.isCompleted);
        }
        return t;
      }).toList();

      await _storage.simpanSemuaTugas(
        listBaru,
      ); // Otomatis tulis setiap perubahan ke JSON
      setState(() {
        _tugas = listBaru;
      });
      _pesan("Status tugas berhasil diperbarui!");
    } catch (e) {
      _pesan(_rapikanPesan(e));
    }
  }

  // =========================================================
  // KODE DI BAWAH INI PERSIS DARI HALAMAN 1 & 2 MODUL ANDA
  // =========================================================

  void _pesan(String teks) {
    if (!mounted) return;
    ScaffoldMessenger.of(context)
      ..clearSnackBars()
      ..showSnackBar(SnackBar(content: Text(teks)));
  }

  String _rapikanPesan(Object e) {
    if (e is FormatException) return e.message;
    final String s = e.toString();
    return s.startsWith('Exception: ') ? s.substring('Exception: '.length) : s;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _tugas == null ? _tampilanMemuat() : _tampilanDaftar(_tugas!),
    );
  }

  Widget _tampilanDaftar(List<Task> tugas) {
    return ListView.builder(
      padding: const EdgeInsets.only(bottom: 88),
      itemCount: tugas.length,
      itemBuilder: (BuildContext context, int i) {
        final Task t = tugas[i];
        return TaskTile(task: t, onToggle: _ubahStatus);
      },
    );
  }

  Widget _tampilanMemuat() {
    return const Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          CircularProgressIndicator(),
          SizedBox(height: 16),
          Text('Memuat tugas dari penyimpanan...'),
        ],
      ),
    );
  }
} // Penutup class _TaskListScreenState
