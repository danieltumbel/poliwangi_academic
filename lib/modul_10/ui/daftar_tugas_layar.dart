import 'package:flutter/material.dart';

import '../../modul_06/data/hasil_pilih.dart';
import '../../modul_09/data/simulasi_tugas.dart';
import '../../modul_06/model/tugas.dart';
import '../state/daftar_tugas_notifier.dart';
import 'detail_bersama_layar.dart';
import '../../modul_06/ui/form_tugas_layar.dart';
import '../../modul_09/ui/widget/tampilan_tugas.dart';

class DaftarTugasLayar extends StatefulWidget {
  const DaftarTugasLayar({super.key, this.perangkat});

  final PerangkatLampiran? perangkat;

  @override
  State<DaftarTugasLayar> createState() => _DaftarTugasLayarState();
}

class _DaftarTugasLayarState extends State<DaftarTugasLayar> {
  late final DaftarTugasNotifier _state;

  @override
  void initState() {
    super.initState();
    _state = DaftarTugasNotifier()..muat(Skenario.berhasil);
  }

  @override
  void dispose() {
    _state.dispose();
    super.dispose();
  }

  Future<void> _tambah() async {
    final tugas = await Navigator.of(context).push<Tugas>(
      MaterialPageRoute(
        builder: (_) => FormTugasLayar(perangkat: widget.perangkat),
      ),
    );
    if (!mounted || tugas == null) return;
    _state.tambah(tugas);
  }

  void _buka(int index) {
    Navigator.of(context).push<void>(
      MaterialPageRoute(
        builder: (_) => DetailBersamaLayar(state: _state, index: index),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: _state,
      builder: (context, _) => TampilanTugas(
        memuat: _state.memuat,
        gagal: _state.gagal,
        daftar: _state.daftar,
        muat: _state.muat,
        tambah: _tambah,
        ubah: _state.ubah,
        buka: _buka,
      ),
    );
  }
}
