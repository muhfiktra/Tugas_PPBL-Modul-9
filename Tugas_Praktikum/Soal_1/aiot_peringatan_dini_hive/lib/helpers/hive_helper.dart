import 'package:hive_flutter/hive_flutter.dart';

import '../models/pembacaan_sensor.dart';

class HiveHelper {
  HiveHelper._();
  static final instance = HiveHelper._();
  static const namaBox = 'pembacaanSensorBox';

  Future<void> init() async {
    await Hive.initFlutter();
    if (!Hive.isAdapterRegistered(0)) {
      Hive.registerAdapter(PembacaanSensorAdapter());
    }
    await Hive.openBox<PembacaanSensor>(namaBox);
  }

  Box<PembacaanSensor> get box => Hive.box<PembacaanSensor>(namaBox);

  Future<void> tambah(PembacaanSensor item) => box.put(item.id, item);

  List<PembacaanSensor> semua() => box.values.toList()
    ..sort((a, b) {
      final urutanWaktu = b.waktu.compareTo(a.waktu);
      return urutanWaktu == 0 ? b.id.compareTo(a.id) : urutanWaktu;
    });

  Future<void> ubah(String id, double nilai) async {
    final lama = box.get(id);
    if (lama == null) return;
    await box.put(
      id,
      PembacaanSensor(
        id: id,
        jenisSensor: lama.jenisSensor,
        nilai: nilai,
        lokasiPos: lama.lokasiPos,
        waktu: lama.waktu,
      ),
    );
  }

  Future<void> hapus(String id) => box.delete(id);
}
