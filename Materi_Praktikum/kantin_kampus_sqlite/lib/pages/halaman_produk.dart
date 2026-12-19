import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive_flutter/hive_flutter.dart';

import '../helpers/hive_helper.dart';
import '../models/produk_favorit.dart';

import '../cubit/keranjang_cubit.dart';
import '../models/produk.dart';
import '../widgets/product_card.dart';
import '../widgets/theme_toggle_button.dart';

class HalamanProduk extends StatelessWidget {
  const HalamanProduk({super.key});
  static const daftarProduk = [
    Produk(id: 'p1', nama: 'Nasi Goreng', harga: 15000),
    Produk(id: 'p2', nama: 'Es Teh Manis', harga: 5000),
    Produk(id: 'p3', nama: 'Ayam Geprek', harga: 18000),
  ];
  Future<void> simpanFavorit(Produk produk) async {
    final box = HiveHelper.box;
    final favorit = ProdukFavorit(
      idProduk: produk.id,
      nama: produk.nama,
      harga: produk.harga,
      catatan: box.get(produk.id)?.catatan ?? '',
    );
    await box.put(produk.id, favorit);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Produk'),
        actions: const [ThemeToggleButton()],
      ),
      body: ValueListenableBuilder(
        valueListenable: HiveHelper.box.listenable(),
        builder: (context, box, _) => ListView.builder(
          itemCount: daftarProduk.length,
          itemBuilder: (context, index) {
            final produk = daftarProduk[index];
            return ProductCard(
              produk: produk,
              favorit: box.containsKey(produk.id),
              onFavorit: () async {
                try {
                  await simpanFavorit(produk);
                } catch (_) {
                  if (context.mounted) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Favorit gagal disimpan.')),
                    );
                  }
                }
              },
              onTambah: () => context.read<KeranjangCubit>().tambah(produk),
            );
          },
        ),
      ),
    );
  }
}
