import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';

import '../helpers/hive_helper.dart';
import '../helpers/pengaturan_helper.dart';
import '../models/pembacaan_sensor.dart';

class SensorState {
  final List<PembacaanSensor> riwayat;
  final Map<String, AmbangSensor> ambang;
  const SensorState(this.riwayat, this.ambang);

  Map<String, PembacaanSensor> get terbaru => PembacaanSensor.terbaru(riwayat);
  String get status => PembacaanSensor.status(riwayat, ambang);
}

class SensorCubit extends Cubit<SensorState> {
  SensorCubit() : super(_baca()) {
    _langganan = HiveHelper.instance.box.watch().listen((_) => muat());
  }

  late final StreamSubscription<dynamic> _langganan;

  static SensorState _baca() => SensorState(
    List.unmodifiable(HiveHelper.instance.semua()),
    Map.unmodifiable(PengaturanHelper.instance.muatAmbang()),
  );

  void muat() {
    if (!isClosed) emit(_baca());
  }

  Future<void> simpanAmbang(String jenis, AmbangSensor ambang) async {
    await PengaturanHelper.instance.simpanAmbang(jenis, ambang);
    muat();
  }

  @override
  Future<void> close() async {
    await _langganan.cancel();
    await super.close();
  }
}
