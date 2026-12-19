import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../models/pembacaan_sensor.dart';

class PengaturanHelper {
  PengaturanHelper._();
  static final instance = PengaturanHelper._();
  late final SharedPreferences _prefs;

  Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
  }

  String _kunci(String jenis) => 'ambang_$jenis';

  Map<String, AmbangSensor> muatAmbang() => {
    for (final jenis in PembacaanSensor.jenis.keys) jenis: _muatJenis(jenis),
  };

  AmbangSensor _muatJenis(String jenis) {
    final mentah = _prefs.getString(_kunci(jenis));
    if (mentah != null) {
      try {
        final nilai = jsonDecode(mentah);
        if (nilai is List && nilai.length == 2) {
          final waspada = bacaNilai(nilai[0].toString());
          final siaga = bacaNilai(nilai[1].toString());
          if (waspada != null && siaga != null && siaga > waspada) {
            return (waspada: waspada, siaga: siaga);
          }
        }
      } on FormatException {
        return PembacaanSensor.ambangAwal[jenis]!;
      }
    }
    return PembacaanSensor.ambangAwal[jenis]!;
  }

  Future<void> simpanAmbang(String jenis, AmbangSensor ambang) async {
    if (!await _prefs.setString(
      _kunci(jenis),
      jsonEncode([ambang.waspada, ambang.siaga]),
    )) {
      throw StateError('Ambang gagal disimpan');
    }
  }
}
