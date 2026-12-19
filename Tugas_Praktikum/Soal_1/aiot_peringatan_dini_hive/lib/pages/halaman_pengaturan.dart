import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../cubit/sensor_cubit.dart';
import '../models/pembacaan_sensor.dart';

class HalamanPengaturan extends StatelessWidget {
  const HalamanPengaturan({super.key});

  @override
  Widget build(BuildContext context) {
    final ambang = context.watch<SensorCubit>().state.ambang;
    return Scaffold(
      appBar: AppBar(title: const Text('Pengaturan Ambang Batas')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          for (final jenis in PembacaanSensor.jenis.keys)
            _FormAmbang(jenis: jenis, ambang: ambang[jenis]!),
        ],
      ),
    );
  }
}

class _FormAmbang extends StatefulWidget {
  const _FormAmbang({required this.jenis, required this.ambang});
  final String jenis;
  final AmbangSensor ambang;

  @override
  State<_FormAmbang> createState() => _FormAmbangState();
}

class _FormAmbangState extends State<_FormAmbang> {
  final form = GlobalKey<FormState>();
  late final waspada = TextEditingController(
    text: widget.ambang.waspada.toString(),
  );
  late final siaga = TextEditingController(
    text: widget.ambang.siaga.toString(),
  );
  bool sibuk = false;

  @override
  void dispose() {
    waspada.dispose();
    siaga.dispose();
    super.dispose();
  }

  Future<void> simpan() async {
    if (!form.currentState!.validate()) return;
    FocusScope.of(context).unfocus();
    final cubit = context.read<SensorCubit>();
    setState(() => sibuk = true);
    var pesan = 'Ambang tersimpan.';
    try {
      await cubit.simpanAmbang(widget.jenis, (
        waspada: bacaNilai(waspada.text)!,
        siaga: bacaNilai(siaga.text)!,
      ));
    } catch (_) {
      pesan = 'Ambang gagal disimpan.';
    }
    if (!mounted) return;
    setState(() => sibuk = false);
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(pesan)));
  }

  @override
  Widget build(BuildContext context) {
    final (nama, satuan) = PembacaanSensor.jenis[widget.jenis]!;
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Form(
          key: form,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(nama, style: Theme.of(context).textTheme.titleMedium),
              const SizedBox(height: 8),
              TextFormField(
                controller: waspada,
                enabled: !sibuk,
                decoration: InputDecoration(labelText: 'Waspada ($satuan)'),
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                validator: (v) => bacaNilai(v!) == null
                    ? 'Masukkan angka nol atau positif'
                    : null,
              ),
              TextFormField(
                controller: siaga,
                enabled: !sibuk,
                decoration: InputDecoration(labelText: 'Siaga ($satuan)'),
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                validator: (v) {
                  final bawah = bacaNilai(waspada.text);
                  final atas = bacaNilai(v!);
                  if (atas == null) return 'Masukkan angka nol atau positif';
                  if (bawah != null && atas <= bawah) {
                    return 'Siaga harus lebih besar dari Waspada';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 8),
              FilledButton(
                onPressed: sibuk ? null : simpan,
                child: const Text('Simpan Ambang'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
