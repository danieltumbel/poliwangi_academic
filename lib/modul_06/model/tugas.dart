class Tugas {
  final String judul;
  final bool selesai;
  final String? lampiran;

  const Tugas(this.judul, {this.selesai = false, this.lampiran});

  Tugas ubahStatus() => Tugas(judul, selesai: !selesai, lampiran: lampiran);
}

String? galatJudul(String? input) =>
    (input == null || input.trim().length < 4)
        ? 'Judul minimal 4 karakter.'
        : null;