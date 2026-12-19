import 'package:flutter/material.dart';

import '../models/pembacaan_sensor.dart';

class SensorCard extends StatelessWidget {
  final String jenis;
  final PembacaanSensor? data;
  const SensorCard(this.jenis, this.data, {super.key});
  @override
  Widget build(BuildContext context) {
    final aturan = PembacaanSensor.jenis[jenis]!;
    final item = data;
    return Card(
      child: ListTile(
        contentPadding: const EdgeInsets.all(14),
        leading: Icon(
          const {
            'ketinggian_air': Icons.waves,
            'pergeseran_tanah': Icons.terrain,
            'curah_hujan': Icons.water_drop_outlined,
          }[jenis],
        ),
        title: Text(aturan.$1),
        subtitle: Text(
          item == null
              ? 'Belum ada data'
              : '${item.lokasiPos}\n${item.tanggal}',
        ),
        trailing: Text(
          item == null ? '—' : '${item.nilai} ${aturan.$2}',
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}
