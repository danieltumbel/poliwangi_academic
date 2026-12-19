import 'package:flutter/material.dart';

import '../../data/hasil_pilih.dart';

class BagianLampiran extends StatelessWidget {
  const BagianLampiran({
    super.key,
    required this.lampiran,
    required this.hasil,
    required this.sedangMemilih,
    required this.onPilih,
    required this.onBukaPengaturan,
  });

  final String? lampiran;
  final HasilPilih? hasil;
  final bool sedangMemilih;
  final ValueChanged<SumberLampiran> onPilih;
  final VoidCallback onBukaPengaturan;

  @override
  Widget build(BuildContext context) {
    final HasilPilih? current = hasil;
    final bool perluPengaturan =
        current is DitolakPermanen || current is LayananMati;

    final (String pesan, Color warna) = switch (current) {
      null => ('Belum ada lampiran.', Colors.grey.shade700),
      Berhasil() => ('Lampiran dipilih.', Colors.green.shade800),
      Dibatalkan() => ('Pemilihan dibatalkan.', Colors.amber.shade900),
      Ditolak() => (
          'Izin ditolak. Ketuk lagi untuk meminta izin.',
          Colors.amber.shade900,
        ),
      DitolakPermanen() => (
          'Izin ditolak permanen. Ubah di pengaturan aplikasi.',
          Colors.amber.shade900,
        ),
      LayananMati() => (
          'Layanan lokasi mati. Aktifkan di pengaturan.',
          Colors.amber.shade900,
        ),
      Galat(:final pesan) => (pesan, Colors.red.shade800),
    };

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: SumberLampiran.values.map((SumberLampiran sumber) {
            final String label = switch (sumber) {
              SumberLampiran.foto => 'Pilih foto',
              SumberLampiran.berkas => 'Pilih berkas',
              SumberLampiran.lokasi => 'Pilih lokasi',
            };
            return OutlinedButton(
              onPressed: sedangMemilih ? null : () => onPilih(sumber),
              child: Text(label),
            );
          }).toList(),
        ),
        const SizedBox(height: 8),
        Text(
          pesan,
          style: TextStyle(color: warna),
        ),
        if (lampiran != null) ...<Widget>[
          const SizedBox(height: 6),
          Text('Lampiran: $lampiran'),
        ],
        if (perluPengaturan) ...<Widget>[
          const SizedBox(height: 8),
          Align(
            alignment: Alignment.centerLeft,
            child: TextButton(
              onPressed: sedangMemilih ? null : onBukaPengaturan,
              child: const Text('Buka pengaturan'),
            ),
          ),
        ],
      ],
    );
  }
}