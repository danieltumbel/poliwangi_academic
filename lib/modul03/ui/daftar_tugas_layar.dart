import 'package:flutter/material.dart';
import '../data/tugas_contoh.dart';
import '../model/tugas.dart';

class DaftarTugasLayar extends StatefulWidget {
  const DaftarTugasLayar({super.key});

  @override
  State<DaftarTugasLayar> createState() => _DaftarTugasLayarState();
}

class _DaftarTugasLayarState extends State<DaftarTugasLayar> {
  // Daftar disimpan sebagai field State (bukan di dalam build)
  final List<Tugas> daftar = [...tugasContoh];

  void ubah(int index) {
    setState(() {
      daftar[index] = daftar[index].ubahStatus();
    });
  }

  @override
  Widget build(BuildContext context) {
    final int jumlahSelesai = daftar.where((tugas) => tugas.selesai).length;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Tugas Kuliah'),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Text(
              '$jumlahSelesai dari ${daftar.length} selesai',
              style: Theme.of(context).textTheme.titleMedium,
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: daftar.length,
              itemBuilder: (context, index) {
                final tugas = daftar[index];
                return CheckboxListTile(
                  title: Text(tugas.judul),
                  value: tugas.selesai,
                  onChanged: (_) => ubah(index),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}