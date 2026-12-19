import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../cubit/theme_cubit.dart';
import '../helpers/pengaturan_helper.dart';

class HalamanPengaturan extends StatefulWidget {
  const HalamanPengaturan({super.key});

  @override
  State<HalamanPengaturan> createState() => _HalamanPengaturanState();
}

class _HalamanPengaturanState extends State<HalamanPengaturan> {
  final controllerNama = TextEditingController();
  Future<void> _tulisanNama = Future.value();
  bool _memuat = true;
  bool _sibuk = false;

  @override
  void initState() {
    super.initState();
    _muatPengaturan();
  }

  Future<void> _muatPengaturan() async {
    final nama = await PengaturanHelper.muatNamaPelanggan();
    if (!mounted) return;
    controllerNama.text = nama;
    setState(() => _memuat = false);
  }

  void _simpanNama(String nilai) {
    _tulisanNama = _tulisanNama.then((_) async {
      try {
        await PengaturanHelper.simpanNamaPelanggan(nilai);
      } catch (_) {
        _pesanGagal();
      }
    });
  }

  void _pesanGagal() {
    if (!mounted) return;
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text('Pengaturan gagal disimpan.')));
  }

  Future<void> _ubahPengaturan(Future<void> Function() ubah) async {
    setState(() => _sibuk = true);
    try {
      await ubah();
    } catch (_) {
      _pesanGagal();
    } finally {
      if (mounted) setState(() => _sibuk = false);
    }
  }

  Future<void> _resetPengaturan() async {
    final tema = context.read<ThemeCubit>();
    FocusScope.of(context).unfocus();
    await _ubahPengaturan(() async {
      await _tulisanNama;
      await PengaturanHelper.resetSemua();
      tema.terapkanTema(false);
      if (mounted) controllerNama.clear();
    });
  }

  @override
  void dispose() {
    controllerNama.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final temaGelap = context.watch<ThemeCubit>().state == ThemeMode.dark;
    return Scaffold(
      appBar: AppBar(title: const Text('Pengaturan')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          SwitchListTile(
            contentPadding: EdgeInsets.zero,
            title: const Text('Mode Gelap'),
            value: temaGelap,
            onChanged: _sibuk
                ? null
                : (nilai) {
                    final tema = context.read<ThemeCubit>();
                    _ubahPengaturan(() => tema.simpanTema(nilai));
                  },
          ),
          const SizedBox(height: 16),
          TextField(
            enabled: !_memuat && !_sibuk,
            controller: controllerNama,
            decoration: const InputDecoration(
              labelText: 'Nama Pelanggan',
              border: OutlineInputBorder(),
            ),
            onChanged: _simpanNama,
          ),
          const SizedBox(height: 24),
          OutlinedButton.icon(
            onPressed: _memuat || _sibuk ? null : _resetPengaturan,
            icon: const Icon(Icons.restore),
            label: const Text('Reset Pengaturan'),
          ),
        ],
      ),
    );
  }
}
