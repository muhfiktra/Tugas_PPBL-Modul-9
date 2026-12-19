# Peringatan Dini Bencana AIoT

Praktikum Modul 9 Soal 1. Dashboard menampilkan pembacaan terbaru per jenis sensor. Halaman Riwayat Sensor menerima koreksi melalui ketukan dan penghapusan melalui geser ke kiri. Halaman Pengaturan menyimpan ambang Waspada dan Siaga per jenis sensor. Indikator memakai tingkat tertinggi dari pembacaan terbaru tiap jenis.

## Menjalankan di Android

1. Aktifkan emulator Android atau sambungkan perangkat.
2. Jalankan `flutter pub get`, lalu `flutter devices`.
3. Jalankan `flutter run -d <id-perangkat>`. ID emulator pengujian adalah `emulator-5554`.

Jalankan `dart run build_runner build --delete-conflicting-outputs` setelah mengubah anotasi atau skema model Hive. Jalankan `flutter analyze` dan `flutter test` untuk pemeriksaan lokal.

Pada Windows, Flutter SDK di jalur berspasi dapat menyebabkan build hook gagal. Gunakan instalasi tanpa spasi atau jalankan Flutter melalui junction dengan jalur tanpa spasi. Konfigurasi Android menonaktifkan Kotlin incremental ketika proyek dan Pub cache berada pada drive berbeda.

Data berasal dari input manual untuk simulasi praktikum. Setelah aplikasi terpasang pada Android, fitur penyimpanan dan pembacaan lokal dapat dijalankan tanpa internet.
