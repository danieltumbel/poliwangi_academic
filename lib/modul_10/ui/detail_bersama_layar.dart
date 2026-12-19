import 'package:flutter/material.dart';

import '../state/daftar_tugas_notifier.dart';

class DetailBersamaLayar extends StatelessWidget {
  const DetailBersamaLayar({
    super.key,
    required this.state,
    required this.index,
  });

  final DaftarTugasNotifier state;
  final int index;

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: state,
      builder: (context, _) {
        final daftar = state.daftar;
        final tugas = daftar[index];
        final selesaiCount = daftar.where((item) => item.selesai).length;
        final lampiran = tugas.lampiran;

        return Scaffold(
          appBar: AppBar(title: const Text('Detail tugas')),
          body: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CheckboxListTile(
                  value: tugas.selesai,
                  title: Text(tugas.judul),
                  onChanged: (_) => state.ubah(index),
                ),
                const SizedBox(height: 8),
                Text('$selesaiCount dari ${daftar.length} selesai'),
                if (lampiran != null) ...[
                  const SizedBox(height: 12),
                  Text('Lampiran: $lampiran'),
                ],
              ],
            ),
          ),
        );
      },
    );
  }
}