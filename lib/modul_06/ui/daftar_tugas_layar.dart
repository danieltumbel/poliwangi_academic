// lib/ui/daftar_tugas_layar.dart
import 'package:flutter/material.dart';

import '../data/hasil_pilih.dart';
import '../model/tugas.dart';
import 'detail_tugas_layar.dart';
import 'form_tugas_layar.dart';
import 'widget/kartu_tugas.dart';

class DaftarTugasLayar extends StatefulWidget {
  const DaftarTugasLayar({super.key, this.perangkat});

  final PerangkatLampiran? perangkat;

  @override
  State<DaftarTugasLayar> createState() => _DaftarTugasLayarState();
}

class _DaftarTugasLayarState extends State<DaftarTugasLayar> {
  final List<Tugas> _daftar = <Tugas>[const Tugas('Tugas 1')];

  void _ubahStatus(int index) {
    setState(() {
      _daftar[index] = _daftar[index].ubahStatus();
    });
  }

  Future<void> _tambahTugas() async {
    final Tugas? hasil = await Navigator.of(context).push<Tugas>(
      MaterialPageRoute<Tugas>(
        builder: (_) => FormTugasLayar(perangkat: widget.perangkat),
      ),
    );

    if (!mounted || hasil == null) return;
    setState(() => _daftar.add(hasil));

    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(const SnackBar(content: Text('Tugas ditambahkan')));
  }

  void _bukaDetail(Tugas tugas) {
    Navigator.of(context).push<void>(
      MaterialPageRoute<void>(builder: (_) => DetailTugasLayar(tugas: tugas)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Daftar Tugas')),
      floatingActionButton: FloatingActionButton(
        onPressed: _tambahTugas,
        tooltip: 'Tambah tugas',
        child: const Icon(Icons.add),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: _daftar.length,
        itemBuilder: (BuildContext context, int index) {
          final Tugas item = _daftar[index];
          return KartuTugas(
            tugas: item,
            onBuka: () => _bukaDetail(item),
            onUbah: () => _ubahStatus(index),
          );
        },
      ),
    );
  }
}