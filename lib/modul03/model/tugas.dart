class Tugas {
  final String id;
  final String judul;
  final bool selesai;

  const Tugas({
    required this.id,
    required this.judul,
    this.selesai = false,
  });

  Tugas ubahStatus() {
    return Tugas(
      id: id,
      judul: judul,
      selesai: !selesai,
    );
  }
}