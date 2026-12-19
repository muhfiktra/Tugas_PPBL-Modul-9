import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../cubit/sensor_cubit.dart';
import '../helpers/hive_helper.dart';
import '../models/pembacaan_sensor.dart';
import '../widgets/status_siaga.dart';

class HalamanRiwayatSensor extends StatelessWidget {
  const HalamanRiwayatSensor({super.key});

  void _gagal(BuildContext context) {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text('Riwayat gagal diperbarui.')));
  }

  Future<void> koreksi(BuildContext context, PembacaanSensor item) async {
    final form = GlobalKey<FormState>();
    double? nilai;
    final hasil = await showDialog<double>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Koreksi nilai'),
        content: Form(
          key: form,
          child: TextFormField(
            initialValue: item.nilai.toString(),
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            validator: (v) =>
                bacaNilai(v!) == null ? 'Nilai tidak valid' : null,
            onSaved: (v) => nilai = bacaNilai(v!),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Batal'),
          ),
          TextButton(
            onPressed: () {
              if (form.currentState!.validate()) {
                form.currentState!.save();
                Navigator.pop(ctx, nilai);
              }
            },
            child: const Text('Simpan'),
          ),
        ],
      ),
    );
    if (hasil == null) return;
    try {
      await HiveHelper.instance.ubah(item.id, hasil);
    } catch (_) {
      if (context.mounted) _gagal(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    final daftar = context.watch<SensorCubit>().state.riwayat;
    return Scaffold(
      appBar: AppBar(
        title: const Text('Riwayat Sensor'),
        bottom: const StatusSiaga(),
      ),
      body: daftar.isEmpty
          ? const Center(child: Text('Belum ada pembacaan'))
          : ListView.builder(
              itemCount: daftar.length,
              itemBuilder: (context, i) {
                final item = daftar[i];
                final aturan = PembacaanSensor.jenis[item.jenisSensor]!;
                return Dismissible(
                  key: ValueKey(item.id),
                  direction: DismissDirection.endToStart,
                  background: Container(
                    color: Colors.red,
                    alignment: Alignment.centerRight,
                    padding: const EdgeInsets.only(right: 20),
                    child: const Icon(Icons.delete, color: Colors.white),
                  ),
                  confirmDismiss: (_) async {
                    try {
                      await HiveHelper.instance.hapus(item.id);
                    } catch (_) {
                      if (context.mounted) _gagal(context);
                    }
                    return false;
                  },
                  child: ListTile(
                    isThreeLine: true,
                    title: Text(aturan.$1),
                    subtitle: Text('${item.lokasiPos}\n${item.tanggal}'),
                    trailing: Text('${item.nilai} ${aturan.$2}'),
                    onTap: () => koreksi(context, item),
                  ),
                );
              },
            ),
    );
  }
}
