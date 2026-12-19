import 'package:geolocator/geolocator.dart';

import 'hasil_pilih.dart';
import 'service_lokasi.dart';

Future<HasilPilih> pilihLokasi(ServiceLokasi service) async {
  try {
    final bool aktif = await service.layananAktif();
    if (!aktif) return const LayananMati();

    LocationPermission izin = await service.cekIzin();
    if (izin == LocationPermission.denied) {
      izin = await service.mintaIzin();
    }

    return switch (izin) {
      LocationPermission.whileInUse || LocationPermission.always => await _bacaPosisi(service),
      LocationPermission.denied || LocationPermission.unableToDetermine => const Ditolak(),
      LocationPermission.deniedForever => const DitolakPermanen(),
    };
  } catch (galat) {
    return Galat('Lokasi tidak dapat dibaca: $galat');
  }
}

Future<HasilPilih> _bacaPosisi(ServiceLokasi service) async {
  final Koordinat p = await service.posisi();
  final String teks =
      'Lokasi ${p.lintang.toStringAsFixed(4)}, ${p.bujur.toStringAsFixed(4)}';
  return Berhasil(teks);
}