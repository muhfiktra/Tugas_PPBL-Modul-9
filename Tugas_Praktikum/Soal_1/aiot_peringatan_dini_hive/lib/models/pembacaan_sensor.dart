import 'package:hive/hive.dart';

part 'pembacaan_sensor.g.dart';

typedef AmbangSensor = ({double waspada, double siaga});

@HiveType(typeId: 0)
class PembacaanSensor {
  @HiveField(0)
  final String id;
  @HiveField(1)
  final String jenisSensor;
  @HiveField(2)
  final double nilai;
  @HiveField(3)
  final String lokasiPos;
  @HiveField(4)
  final DateTime waktu;

  const PembacaanSensor({
    required this.id,
    required this.jenisSensor,
    required this.nilai,
    required this.lokasiPos,
    required this.waktu,
  });

  String get tanggal => waktu.toLocal().toString().substring(0, 19);

  static const jenis = {
    'ketinggian_air': ('Ketinggian air', 'cm'),
    'pergeseran_tanah': ('Pergeseran tanah', 'mm'),
    'curah_hujan': ('Curah hujan', 'mm/jam'),
  };

  static const Map<String, AmbangSensor> ambangAwal = {
    'ketinggian_air': (waspada: 100, siaga: 200),
    'pergeseran_tanah': (waspada: 5, siaga: 10),
    'curah_hujan': (waspada: 20, siaga: 50),
  };

  int level(AmbangSensor ambang) {
    if (nilai >= ambang.siaga) return 2;
    if (nilai >= ambang.waspada) return 1;
    return 0;
  }

  static Map<String, PembacaanSensor> terbaru(List<PembacaanSensor> data) {
    final hasil = <String, PembacaanSensor>{};
    for (final item in data) {
      hasil.putIfAbsent(item.jenisSensor, () => item);
    }
    return hasil;
  }

  static String status(
    List<PembacaanSensor> data,
    Map<String, AmbangSensor> ambang,
  ) {
    if (data.isEmpty) return 'Belum ada data';
    final tertinggi = terbaru(data).values
        .map((item) => item.level(ambang[item.jenisSensor]!))
        .reduce((a, b) => a > b ? a : b);
    return ['Aman', 'Waspada', 'Siaga'][tertinggi];
  }
}

double? bacaNilai(String input) {
  final nilai = double.tryParse(input.trim().replaceAll(',', '.'));
  return nilai != null && nilai.isFinite && nilai >= 0 ? nilai : null;
}
