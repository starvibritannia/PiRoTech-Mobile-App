# PiRoTech Mobile App

Selamat datang di repositori resmi **PiRoTech Mobile App**! Aplikasi ini dikembangkan untuk memudahkan pemantauan dan interaksi data berbasis IoT/Mobile secara real-time.

## Tentang Projek

PiRoTech adalah aplikasi mobile berbasis Flutter yang dirancang untuk monitoring data suhu pembakaran alat pirolisis plastik dengan integrasi perangkat IoT dan Firebase yang aman dan efisien.

## Fitur Utama

- **Real-time Monitoring:** Pantau data secara instan melalui integrasi Firebase Realtime Database.
- **Autentikasi Aman:** Sistem login yang terintegrasi dengan Firebase Authentication.
- **Visualisasi Data:** Grafik interaktif untuk mempermudah pembacaan tren data.
- **Notifikasi Lokal:** Pemberitahuan penting langsung ke perangkat pengguna.
- **Prediksi Suhu (Machine Learning):** Kartu prediksi di layar Monitoring yang menampilkan estimasi sisa waktu menuju 150 °C, lalu otomatis lanjut ke 200 °C setelah 150 °C tercapai. Prediksi mulai muncul setelah sesi berjalan 15 menit dan diperbarui tiap 30 detik selama proses berjalan.
- **Estimasi Hasil Pirolisis:** Perhitungan yield, densitas, residu, dan emisi karbon yang sinkron dengan web monitoring.
- **Kontrol Proses:** Start, jeda, lanjut, dan stop pembakaran yang tersinkron dengan web monitoring.
- **Log Activity & Export CSV:** Riwayat sesi pembakaran lengkap dengan detail hasil dan ekspor CSV.

## Prediksi Suhu (ML)

Fitur prediksi suhu memanggil endpoint API web monitoring PiRoTech:

- `POST https://monitoring.pirotech.id/api/predict/t150`

Aplikasi mengirim `startTs` (waktu mulai sesi), `berat_kg`, `jenis_plastik`, dan `current_temp_c` menggunakan Firebase ID Token. Respons berisi status `collecting`, `ready`, atau `reached` beserta estimasi sisa menit dan proyeksi suhu 5 dan 10 menit ke depan.

Untuk pengujian lokal, ubah `baseUrl` di `lib/services/prediction_service.dart` ke `http://10.0.2.2:3000` (emulator Android) atau `http://<IP_LAPTOP>:3000` (perangkat fisik di Wi-Fi yang sama).

## Teknologi yang Digunakan

- **Framework:** [Flutter](https://flutter.dev/)
- **Backend/Database:** [Firebase](https://firebase.google.com/) (Auth, Realtime Database)
- **HTTP Client:** [`http`](https://pub.dev/packages/http)
- **State Management:** [-]
- **Language:** Dart

## Cara Menjalankan Projek

1. Pastikan Flutter SDK sudah terinstall di perangkatmu.
2. Clone repositori ini:
   `git clone https://github.com/starvibritannia/PiRoTech-Mobile-App.git`
3. Masuk ke folder projek:
   `cd PiRoTech-Mobile-App`
4. Jalankan perintah untuk mengunduh dependencies:
   `flutter pub get`
5. Jalankan aplikasi:
   `flutter run`

## Kontribusi

Repositori ini terbuka untuk pengembangan lebih lanjut. Jika kamu memiliki saran atau ingin melaporkan bug, silakan buat [Issue](https://github.com/starvibritannia/PiRoTech-Mobile-App/issues) baru!

## Lisensi

Projek ini dikembangkan oleh JAMES Enterprise. Semua hak dilindungi.

---
