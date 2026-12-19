import 'package:flutter/material.dart';

import '../../model/tugas.dart';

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
    return Card(
      child: ListTile(
        onTap: onBuka,
        title: Text(tugas.judul),
        subtitle: Text(tugas.selesai ? 'Selesai' : 'Belum selesai'),
        trailing: Checkbox(
          value: tugas.selesai,
          onChanged: (_) => onUbah(),
        ),
      ),
    );
  }
}