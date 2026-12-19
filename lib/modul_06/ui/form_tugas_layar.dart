import 'package:flutter/material.dart';

import '../data/hasil_pilih.dart';
import '../model/tugas.dart';
import '../ui/widget/bagian_lampiran.dart';

class FormTugasLayar extends StatefulWidget {
  const FormTugasLayar({super.key, this.perangkat});

  final PerangkatLampiran? perangkat;

  @override
  State<FormTugasLayar> createState() => _FormTugasLayarState();
}

class _FormTugasLayarState extends State<FormTugasLayar> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController _judulController = TextEditingController();

  String? _lampiran;
  HasilPilih? _hasil;
  bool _sedangMemilih = false;

  @override
  void dispose() {
    _judulController.dispose();
    super.dispose();
  }

  void _simpan() {
    if (_sedangMemilih) return;
    final bool valid = _formKey.currentState?.validate() ?? false;
    if (!valid) return;

    Navigator.of(
      context,
    ).pop(Tugas(_judulController.text.trim(), lampiran: _lampiran));
  }

  void _batal() {
    if (_sedangMemilih) return;
    Navigator.of(context).pop();
  }

  Future<void> _pilih(SumberLampiran sumber) async {
    final PerangkatLampiran? perangkat = widget.perangkat;
    if (perangkat == null || _sedangMemilih) return;

    setState(() {
      _sedangMemilih = true;
      _hasil = null;
    });

    HasilPilih hasil;
    try {
      hasil = await perangkat.pilih(sumber);
    } catch (galat) {
      hasil = Galat('Gagal memilih lampiran: $galat');
    }

    if (!mounted) return;
    setState(() {
      _hasil = hasil;
      if (hasil is Berhasil) {
        _lampiran = hasil.lampiran;
      }
      _sedangMemilih = false;
    });
  }

  Future<void> _bukaPengaturan() async {
    final PerangkatLampiran? perangkat = widget.perangkat;
    final HasilPilih? hasil = _hasil;
    if (perangkat == null || hasil == null || _sedangMemilih) return;

    setState(() => _sedangMemilih = true);
    try {
      await perangkat.bukaPengaturan(hasil);
    } finally {
      if (mounted) {
        setState(() => _sedangMemilih = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Tambah tugas')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              TextFormField(
                controller: _judulController,
                autofocus: true,
                decoration: const InputDecoration(
                  labelText: 'Judul tugas',
                  border: OutlineInputBorder(),
                ),
                validator: galatJudul,
                onFieldSubmitted: (_) => _simpan(),
              ),
              if (widget.perangkat != null) ...<Widget>[
                const SizedBox(height: 12),
                BagianLampiran(
                  lampiran: _lampiran,
                  hasil: _hasil,
                  sedangMemilih: _sedangMemilih,
                  onPilih: _pilih,
                  onBukaPengaturan: _bukaPengaturan,
                ),
              ],
              const SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: <Widget>[
                  TextButton(onPressed: _batal, child: const Text('Batal')),
                  const SizedBox(width: 8),
                  FilledButton(onPressed: _simpan, child: const Text('Simpan')),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
