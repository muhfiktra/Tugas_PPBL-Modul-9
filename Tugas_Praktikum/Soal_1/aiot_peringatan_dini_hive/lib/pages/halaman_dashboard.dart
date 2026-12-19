import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../cubit/sensor_cubit.dart';
import '../models/pembacaan_sensor.dart';
import '../widgets/theme_toggle_button.dart';
import '../widgets/sensor_card.dart';
import '../widgets/primary_button.dart';
import '../widgets/status_siaga.dart';
import 'halaman_pengaturan.dart';
import 'halaman_input_sensor.dart';
import 'halaman_riwayat_sensor.dart';

class HalamanDashboard extends StatelessWidget {
  const HalamanDashboard({super.key});
  @override
  Widget build(BuildContext context) {
    final data = context.watch<SensorCubit>().state.terbaru;
    Future<void> buka(Widget halaman) async {
      await Navigator.push(context, MaterialPageRoute(builder: (_) => halaman));
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Dashboard Sensor'),
        bottom: const StatusSiaga(),
        actions: [
          const ThemeToggleButton(),
          IconButton(
            tooltip: 'Pengaturan Ambang Batas',
            icon: const Icon(Icons.settings),
            onPressed: () => buka(const HalamanPengaturan()),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.symmetric(vertical: 16),
        children: [
          const Center(child: Text('Pemantauan BPBD • Simulasi')),
          const SizedBox(height: 12),
          for (final jenis in PembacaanSensor.jenis.keys)
            SensorCard(jenis, data[jenis]),
          const SizedBox(height: 18),
          Center(
            child: PrimaryButton(
              label: 'Tambah pembacaan',
              icon: Icons.add,
              onPressed: () => buka(const HalamanInputSensor()),
            ),
          ),
          TextButton.icon(
            onPressed: () => buka(const HalamanRiwayatSensor()),
            icon: const Icon(Icons.history),
            label: const Text('Riwayat Sensor'),
          ),
        ],
      ),
    );
  }
}
