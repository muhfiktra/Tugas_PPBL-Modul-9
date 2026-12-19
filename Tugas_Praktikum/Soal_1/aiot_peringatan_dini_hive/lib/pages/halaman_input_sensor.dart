import 'package:flutter/material.dart';

import '../helpers/hive_helper.dart';
import '../models/pembacaan_sensor.dart';

class HalamanInputSensor extends StatefulWidget {
  const HalamanInputSensor({super.key});
  @override
  State<HalamanInputSensor> createState() => _FormState();
}

class _FormState extends State<HalamanInputSensor> {
  final form = GlobalKey<FormState>();
  String jenis = PembacaanSensor.jenis.keys.first;
  String lokasi = '';
  double nilai = 0;
  bool sibuk = false;
  Future<void> simpan() async {
    if (!form.currentState!.validate()) return;
    form.currentState!.save();
    setState(() => sibuk = true);
    try {
      final waktu = DateTime.now();
      final awalan = waktu.microsecondsSinceEpoch.toString();
      var id = awalan;
      var urutan = 0;
      while (HiveHelper.instance.box.containsKey(id)) {
        id = '$awalan-${++urutan}';
      }
      await HiveHelper.instance.tambah(
        PembacaanSensor(
          id: id,
          jenisSensor: jenis,
          nilai: nilai,
          lokasiPos: lokasi,
          waktu: waktu,
        ),
      );
      if (mounted) Navigator.pop(context);
    } catch (e) {
      if (!mounted) return;
      setState(() => sibuk = false);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Gagal menyimpan pembacaan.')),
      );
    }
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Pembacaan Baru')),
    body: Form(
      autovalidateMode: AutovalidateMode.onUserInteraction,
      key: form,
      child: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          DropdownButtonFormField<String>(
            initialValue: jenis,
            decoration: const InputDecoration(labelText: 'Jenis sensor'),
            items: [
              for (final entry in PembacaanSensor.jenis.entries)
                DropdownMenuItem(value: entry.key, child: Text(entry.value.$1)),
            ],
            onChanged: (v) => setState(() => jenis = v!),
          ),
          TextFormField(
            decoration: InputDecoration(
              labelText: 'Nilai (${PembacaanSensor.jenis[jenis]!.$2})',
            ),
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            validator: (v) => bacaNilai(v!) == null
                ? 'Masukkan angka nol atau positif'
                : null,
            onSaved: (v) => nilai = bacaNilai(v!)!,
          ),
          TextFormField(
            decoration: const InputDecoration(labelText: 'Lokasi pos'),
            validator: (v) => v!.trim().isEmpty ? 'Isi lokasi pos' : null,
            onSaved: (v) => lokasi = v!.trim(),
          ),
          const SizedBox(height: 24),
          ElevatedButton(
            onPressed: sibuk ? null : simpan,
            child: const Text('Simpan'),
          ),
        ],
      ),
    ),
  );
}
