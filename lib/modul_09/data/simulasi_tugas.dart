import '../../modul_06/model/tugas.dart';
import 'tugas_contoh.dart';

enum Skenario { berhasil, kosong, gagal }

Future<List<Tugas>> muatSimulasi(Skenario skenario) async {
  await Future<void>.delayed(const Duration(milliseconds: 600));
  return switch (skenario) {
    Skenario.berhasil => tugasContoh,
    Skenario.kosong => const <Tugas>[],
    Skenario.gagal => throw StateError('Sumber data gagal'),
  };
}
