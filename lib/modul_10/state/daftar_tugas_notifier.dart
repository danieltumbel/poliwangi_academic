import 'package:flutter/foundation.dart';

import '../../modul_09/data/simulasi_tugas.dart';
import '../../modul_06/model/tugas.dart';

typedef AmbilTugas = Future<List<Tugas>> Function(Skenario skenario);

class DaftarTugasNotifier extends ChangeNotifier {
  DaftarTugasNotifier({AmbilTugas? ambil}) : _ambil = ambil ?? muatSimulasi;

  final AmbilTugas _ambil;

  bool _memuat = false;
  bool _gagal = false;
  List<Tugas> _daftar = const <Tugas>[];
  List<Tugas>? _daftarKerja;
  bool _ditutup = false;

  bool get memuat => _memuat;
  bool get gagal => _gagal;
  List<Tugas> get daftar => List<Tugas>.unmodifiable(_daftar);

  Future<void> muat(Skenario skenario) async {
    _memuat = true;
    _gagal = false;
    notifyListeners();

    try {
      final hasil = await _ambil(skenario);
      if (_ditutup) return;

      if (skenario == Skenario.berhasil) {
        _daftarKerja ??= List<Tugas>.of(hasil);
        _daftar = List<Tugas>.of(_daftarKerja!);
      } else {
        _daftar = List<Tugas>.of(hasil);
      }
      _gagal = false;
    } catch (_) {
      if (_ditutup) return;
      _gagal = true;
    } finally {
      if (!_ditutup) {
        _memuat = false;
        notifyListeners();
      }
    }
  }

  void _perbaruiDaftar(List<Tugas> baru) {
    _daftarKerja = List<Tugas>.of(baru);
    _daftar = List<Tugas>.of(baru);
    _gagal = false;
    if (!_ditutup) {
      notifyListeners();
    }
  }

  void tambah(Tugas tugas) {
    final dasar = _daftarKerja ?? _daftar;
    _perbaruiDaftar(<Tugas>[...dasar, tugas]);
  }

  void ubah(int index) {
    final dasar = _daftarKerja ?? _daftar;
    if (index < 0 || index >= dasar.length) return;

    final diperbarui = <Tugas>[
      for (var i = 0; i < dasar.length; i++)
        i == index ? dasar[i].ubahStatus() : dasar[i],
    ];
    _perbaruiDaftar(diperbarui);
  }

  @override
  void dispose() {
    _ditutup = true;
    super.dispose();
  }
}
