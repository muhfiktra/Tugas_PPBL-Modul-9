import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';

import '../helpers/hive_helper.dart';
import '../models/produk_favorit.dart';

class HalamanFavorit extends StatelessWidget {
  const HalamanFavorit({super.key});

  Future<void> ubahCatatan(ProdukFavorit favorit, String catatanBaru) async {
    final catatanLama = favorit.catatan;
    favorit.catatan = catatanBaru;
    try {
      await favorit.save();
    } catch (_) {
      favorit.catatan = catatanLama;
      rethrow;
    }
  }

  Future<void> _tampilkanDialogUbah(
    BuildContext context,
    ProdukFavorit favorit,
  ) async {
    var catatan = favorit.catatan;
    final catatanBaru = await showDialog<String>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Ubah Catatan'),
        content: TextFormField(
          initialValue: catatan,
          decoration: const InputDecoration(hintText: 'Catatan pribadi'),
          onChanged: (nilai) => catatan = nilai,
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Batal'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, catatan),
            child: const Text('Simpan'),
          ),
        ],
      ),
    );
    if (catatanBaru != null && favorit.isInBox) {
      try {
        await ubahCatatan(favorit, catatanBaru);
      } catch (_) {
        if (context.mounted) _gagal(context);
      }
    }
  }

  void _gagal(BuildContext context) {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text('Favorit gagal diperbarui.')));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Produk Favorit')),
      body: ValueListenableBuilder(
        valueListenable: HiveHelper.box.listenable(),
        builder: (context, box, _) {
          final daftarFavorit = box.values.toList();
          if (daftarFavorit.isEmpty) {
            return const Center(child: Text('Belum ada produk favorit'));
          }
          return ListView.builder(
            itemCount: daftarFavorit.length,
            itemBuilder: (context, index) {
              final favorit = daftarFavorit[index];
              return Dismissible(
                key: ValueKey(favorit.idProduk),
                direction: DismissDirection.endToStart,
                background: Container(
                  color: Colors.red,
                  alignment: Alignment.centerRight,
                  padding: const EdgeInsets.only(right: 20),
                  child: const Icon(Icons.delete, color: Colors.white),
                ),
                confirmDismiss: (_) async {
                  try {
                    await favorit.delete();
                  } catch (_) {
                    if (context.mounted) _gagal(context);
                  }
                  return false;
                },
                child: ListTile(
                  title: Text(favorit.nama),
                  subtitle: Text('Rp${favorit.harga}\n${favorit.catatan}'),
                  trailing: IconButton(
                    icon: const Icon(Icons.edit),
                    tooltip: 'Ubah Catatan',
                    onPressed: () => _tampilkanDialogUbah(context, favorit),
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
