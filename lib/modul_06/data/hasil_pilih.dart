enum SumberLampiran { foto, berkas, lokasi }

sealed class HasilPilih {
  const HasilPilih();
}

final class Berhasil extends HasilPilih {
  final String lampiran;
  const Berhasil(this.lampiran);
}

final class Dibatalkan extends HasilPilih {
  const Dibatalkan();
}

final class Ditolak extends HasilPilih {
  const Ditolak();
}

final class DitolakPermanen extends HasilPilih {
  const DitolakPermanen();
}

final class LayananMati extends HasilPilih {
  const LayananMati();
}

final class Galat extends HasilPilih {
  final String pesan;
  const Galat(this.pesan);
}

abstract interface class PerangkatLampiran {
  Future<HasilPilih> pilih(SumberLampiran sumber);
  Future<void> bukaPengaturan(HasilPilih hasil);
}