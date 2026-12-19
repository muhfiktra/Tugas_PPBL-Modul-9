# Kantin Kampus

Proyek lanjutan Modul 8 untuk praktikum Modul 9. Hive menyimpan produk favorit. SharedPreferences menyimpan mode tema dan nama pelanggan. Alur keranjang, checkout, serta riwayat pesanan SQLite tetap tersedia.

## Menjalankan di Android

1. Aktifkan emulator Android atau sambungkan perangkat.
2. Jalankan `flutter pub get`, lalu `flutter devices`.
3. Jalankan `flutter run -d <id-perangkat>`. ID emulator pengujian adalah `emulator-5554`.

Jalankan `dart run build_runner build --delete-conflicting-outputs` setelah mengubah anotasi atau skema model Hive. Jalankan `flutter analyze` dan `flutter test` untuk pemeriksaan lokal.

Pada Windows, Flutter SDK di jalur berspasi dapat menyebabkan build hook gagal. Gunakan instalasi tanpa spasi atau jalankan Flutter melalui junction dengan jalur tanpa spasi. Konfigurasi Android menonaktifkan Kotlin incremental ketika proyek dan Pub cache berada pada drive berbeda.

Untuk pengujian web, jalankan `Jalankan_Chrome.cmd` atau `flutter run -d chrome --web-port=8188`. Gunakan profil dan port yang sama saat memeriksa persistensi. SQLite web memerlukan `web/sqlite3.wasm` dan `web/sqflite_sw.js`.
