import 'package:flutter/material.dart';

import '../../data/simulasi_tugas.dart';
import '../../data/sinkron_simulasi.dart';
import '../../../modul_06/model/tugas.dart';
import 'isi_daftar_tugas.dart';
import 'progres_sinkron.dart';

class TampilanTugas extends StatelessWidget {
  final bool memuat;
  final bool gagal;
  final List<Tugas> daftar;
  final ValueChanged<Skenario> muat;
  final VoidCallback tambah;
  final ValueChanged<int> ubah;
  final ValueChanged<int> buka;

  const TampilanTugas({
    super.key,
    required this.memuat,
    required this.gagal,
    required this.daftar,
    required this.muat,
    required this.tambah,
    required this.ubah,
    required this.buka,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Tugas Kuliah')),
      floatingActionButton: FloatingActionButton(
        onPressed: memuat || gagal ? null : tambah,
        tooltip: 'Tambah tugas',
        child: const Icon(Icons.add),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Wrap(
              spacing: 8,
              children: [
                for (final skenario in Skenario.values)
                  OutlinedButton(
                    onPressed: memuat ? null : () => muat(skenario),
                    child: Text(skenario.name),
                  ),
              ],
            ),
            const ProgresSinkron(mulai: sinkronSimulasi),
            Expanded(
              child: IsiDaftarTugas(
                memuat: memuat,
                gagal: gagal,
                daftar: daftar,
                muat: muat,
                ubah: ubah,
                buka: buka,
              ),
            ),
          ],
        ),
      ),
    );
  }
}