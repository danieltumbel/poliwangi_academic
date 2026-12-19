Stream<double> sinkronSimulasi({
  bool gagal = false,
  Duration jeda = const Duration(milliseconds: 400),
}) async* {
  const langkah = 5;
  for (var i = 0; i <= langkah; i++) {
    await Future<void>.delayed(jeda);
    if (gagal && i == 3) throw StateError('Koneksi terputus');
    yield i / langkah;
  }
}