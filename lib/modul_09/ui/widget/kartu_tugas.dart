import 'package:flutter/material.dart';

import '../../../modul_06/model/tugas.dart';

class KartuTugas extends StatelessWidget {
  const KartuTugas({
    super.key,
    required this.tugas,
    required this.onBuka,
    required this.onUbah,
  });

  final Tugas tugas;
  final VoidCallback onBuka;
  final VoidCallback onUbah;

  @override
  Widget build(BuildContext context) {
    final lampiran = tugas.lampiran;

    return Card(
      child: ListTile(
        onTap: onBuka,
        title: Text(tugas.judul),
        subtitle: Text(
          lampiran == null
              ? (tugas.selesai ? 'Selesai' : 'Belum selesai')
              : '${tugas.selesai ? 'Selesai' : 'Belum selesai'} • $lampiran',
        ),
        trailing: Checkbox(
          value: tugas.selesai,
          onChanged: (_) => onUbah(),
        ),
      ),
    );
  }
}