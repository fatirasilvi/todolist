# Flutter ToDo Firestore (UAS)

Aplikasi To-Do sederhana menggunakan Firebase Auth (Email/Password + Google) dan Firestore.

## Struktur
- `lib/main.dart`
- `lib/pages/*`
- `lib/services/auth_service.dart`
- `lib/models/task.dart`

## Setup singkat
1. Buat project Firebase, aktifkan Authentication (Email/Password + Google) dan Firestore.
2. (Opsional tetapi direkomendasikan) Jalankan `flutterfire configure` untuk menghasilkan `lib/firebase_options.dart`.
3. Tambahkan `google-services.json` (Android) dan `GoogleService-Info.plist` (iOS) sesuai instruksi Firebase.
4. Tambahkan dependencies di `pubspec.yaml` dan jalankan `flutter pub get`.
5. Jalankan `flutter run`.

## Catatan untuk video tutorial
- Tunjukkan langkah: clone repo → tambah file konfigurasi Firebase → jalankan app.
- Untuk memberi kesan kamu 'memodifikasi' repo: jelaskan kamu menambahkan `Auth` & `Add/Edit` features dan tunjukkan commit message.

