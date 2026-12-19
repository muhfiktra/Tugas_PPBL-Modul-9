import 'dart:io';

import 'package:hive/hive.dart';
import 'package:kantin_kampus_sqlite/helpers/hive_helper.dart';
import 'package:kantin_kampus_sqlite/models/produk_favorit.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kantin_kampus_sqlite/main.dart';
import 'package:kantin_kampus_sqlite/cubit/keranjang_cubit.dart';
import 'package:kantin_kampus_sqlite/pages/halaman_produk.dart';

void main() {
  late Directory direktori;

  setUp(() async {
    direktori = await Directory.systemTemp.createTemp('kantin_modul9_');
    Hive.init(direktori.path);
    if (!Hive.isAdapterRegistered(0)) {
      Hive.registerAdapter(ProdukFavoritAdapter());
    }
    await Hive.openBox<ProdukFavorit>(HiveHelper.namaBoxFavorit);
  });

  tearDown(() async {
    await Hive.close();
    await direktori.delete(recursive: true);
  });

  testWidgets('Produk dan navigasi keranjang', (tester) async {
    await tester.pumpWidget(const KantinKampusApp());
    expect(find.text('Nasi Goreng'), findsOneWidget);
    await tester.tap(find.text('Keranjang'));
    await tester.pumpAndSettle();
    expect(find.text('Kosongkan'), findsOneWidget);
  });
  test('Jumlah dan subtotal keranjang', () {
    final cubit = KeranjangCubit();
    final produk = HalamanProduk.daftarProduk.first;
    cubit.tambah(produk);
    cubit.tambah(produk);
    expect(cubit.state.single.subtotal, 30000);
    cubit.kurangi(produk);
    expect(cubit.state.single.jumlah, 1);
    cubit.kosongkan();
    expect(cubit.state, isEmpty);
    cubit.close();
  });
}
