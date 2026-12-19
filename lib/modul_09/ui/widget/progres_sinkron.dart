import 'package:flutter/material.dart';

class ProgresSinkron extends StatefulWidget {
  final Stream<double> Function() mulai;

  const ProgresSinkron({super.key, required this.mulai});

  @override
  State<ProgresSinkron> createState() => _ProgresSinkronState();
}

class _ProgresSinkronState extends State<ProgresSinkron> {
  Stream<double>? _aliran;

  void _mulai() => setState(() => _aliran = widget.mulai());

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<double>(
      key: ObjectKey(_aliran),
      stream: _aliran,
      builder: (context, snapshot) {
        final berjalan = _aliran != null &&
            snapshot.connectionState != ConnectionState.done &&
            !snapshot.hasError;
        final nilai = snapshot.data ?? 0;

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            OutlinedButton(
              onPressed: berjalan ? null : _mulai,
              child: const Text('Sinkronkan'),
            ),
            if (_aliran != null && !snapshot.hasError)
              LinearProgressIndicator(value: nilai),
            if (snapshot.hasError) const Text('Sinkronisasi terputus.'),
            if (snapshot.connectionState == ConnectionState.done &&
                !snapshot.hasError)
              const Text('Sinkronisasi selesai.'),
          ],
        );
      },
    );
  }
}