import 'package:flutter/material.dart';

import '../modul_06/data/perangkat_nyata.dart';
import '../modul_06/ui/daftar_tugas_layar.dart';

void main() => runApp(
  MaterialApp(
    title: 'Tugas Kuliah - Pertemuan 09',
    debugShowCheckedModeBanner: false,
    theme: ThemeData(
      colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
      useMaterial3: true,
    ),
    home: DaftarTugasLayar(perangkat: PerangkatNyata()),
  ),
);
