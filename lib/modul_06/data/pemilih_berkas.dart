import 'package:file_picker/file_picker.dart';

import 'hasil_pilih.dart';

Future<HasilPilih> pilihBerkas() async {
  try {
    final dynamic berkas = await FilePicker.pickFile();
    if (berkas == null) return const Dibatalkan();
    final String nama = (berkas.name as String?) ?? berkas.toString();
    return Berhasil(nama);
  } catch (galat) {
    return Galat('Berkas tidak dapat dipilih: $galat');
  }
}