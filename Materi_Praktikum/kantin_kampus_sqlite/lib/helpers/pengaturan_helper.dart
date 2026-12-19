import 'package:shared_preferences/shared_preferences.dart';

class PengaturanHelper {
  PengaturanHelper._();
  static const String kunciTemaGelap = 'tema_gelap';
  static const String kunciNamaPelanggan = 'nama_pelanggan';

  static Future<bool> muatTemaGelap() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(kunciTemaGelap) ?? false;
  }

  static Future<void> simpanTemaGelap(bool aktif) async {
    final prefs = await SharedPreferences.getInstance();
    if (!await prefs.setBool(kunciTemaGelap, aktif)) {
      throw StateError('Gagal menyimpan tema');
    }
  }

  static Future<String> muatNamaPelanggan() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(kunciNamaPelanggan) ?? '';
  }

  static Future<void> simpanNamaPelanggan(String nama) async {
    final prefs = await SharedPreferences.getInstance();
    if (!await prefs.setString(kunciNamaPelanggan, nama)) {
      throw StateError('Gagal menyimpan nama pelanggan');
    }
  }

  static Future<void> resetSemua() async {
    final prefs = await SharedPreferences.getInstance();
    final hasil = await Future.wait([
      prefs.remove(kunciTemaGelap),
      prefs.remove(kunciNamaPelanggan),
    ]);
    if (hasil.contains(false)) throw StateError('Gagal mereset pengaturan');
  }
}
