import 'hasil_pilih.dart';
import 'pemilih_berkas.dart';
import 'pemilih_foto.dart';
import 'pemilih_lokasi.dart';
import 'service_lokasi.dart';

final class PerangkatNyata implements PerangkatLampiran {
  PerangkatNyata({ServiceLokasi? serviceLokasi})
      : _serviceLokasi = serviceLokasi ?? const ServiceLokasiGeolocator();

  final ServiceLokasi _serviceLokasi;

  @override
  Future<HasilPilih> pilih(SumberLampiran sumber) async {
    try {
      return switch (sumber) {
        SumberLampiran.foto => await pilihFoto(),
        SumberLampiran.berkas => await pilihBerkas(),
        SumberLampiran.lokasi => await pilihLokasi(_serviceLokasi),
      };
    } catch (galat) {
      return Galat('Gagal memilih lampiran: $galat');
    }
  }

  @override
  Future<void> bukaPengaturan(HasilPilih hasil) async {
    switch (hasil) {
      case DitolakPermanen():
        await _serviceLokasi.bukaPengaturanAplikasi();
      case LayananMati():
        await _serviceLokasi.bukaPengaturanLokasi();
      case Berhasil():
      case Dibatalkan():
      case Ditolak():
      case Galat():
        break;
    }
  }
}