import 'package:geolocator/geolocator.dart';

typedef Koordinat = ({double lintang, double bujur});

abstract interface class ServiceLokasi {
  Future<bool> layananAktif();
  Future<LocationPermission> cekIzin();
  Future<LocationPermission> mintaIzin();
  Future<Koordinat> posisi();
  Future<bool> bukaPengaturanAplikasi();
  Future<bool> bukaPengaturanLokasi();
}

final class ServiceLokasiGeolocator implements ServiceLokasi {
  const ServiceLokasiGeolocator();

  @override
  Future<bool> layananAktif() => Geolocator.isLocationServiceEnabled();

  @override
  Future<LocationPermission> cekIzin() => Geolocator.checkPermission();

  @override
  Future<LocationPermission> mintaIzin() => Geolocator.requestPermission();

  @override
  Future<Koordinat> posisi() async {
    final Position p = await Geolocator.getCurrentPosition();
    return (lintang: p.latitude, bujur: p.longitude);
  }

  @override
  Future<bool> bukaPengaturanAplikasi() => Geolocator.openAppSettings();

  @override
  Future<bool> bukaPengaturanLokasi() => Geolocator.openLocationSettings();
}