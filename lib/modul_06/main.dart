import 'package:flutter/material.dart';

import 'data/perangkat_nyata.dart';
import 'ui/daftar_tugas_layar.dart';

void main() {
  runApp(
    MaterialApp(
      title: 'Tugas Kuliah - Modul 06',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
        useMaterial3: true,
      ),
      home: DaftarTugasLayar(perangkat: PerangkatNyata()),
    ),
  );
}