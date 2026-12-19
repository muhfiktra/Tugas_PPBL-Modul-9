import 'package:flutter_test/flutter_test.dart';
import 'package:aiot_peringatan_dini_hive/models/pembacaan_sensor.dart';

void main() {
  test('Validasi angka sensor', () {
    expect(bacaNilai('-1'), isNull);
    expect(bacaNilai('NaN'), isNull);
    expect(bacaNilai('2,5'), 2.5);
  });
  test('Status memakai nilai terbaru per jenis', () {
    PembacaanSensor ukur(String jenis, double nilai) => PembacaanSensor(
      id: '$jenis-$nilai',
      jenisSensor: jenis,
      nilai: nilai,
      lokasiPos: 'Pos A',
      waktu: DateTime.now(),
    );
    final data = [ukur('ketinggian_air', 80), ukur('ketinggian_air', 220)];
    expect(PembacaanSensor.status(data, PembacaanSensor.ambangAwal), 'Aman');
    data.insert(0, ukur('pergeseran_tanah', 5));
    expect(PembacaanSensor.status(data, PembacaanSensor.ambangAwal), 'Waspada');
    data.insert(0, ukur('curah_hujan', 50));
    expect(PembacaanSensor.status(data, PembacaanSensor.ambangAwal), 'Siaga');
  });
}
