# LMS Flutter Project

LMS adalah aplikasi Flutter yang diorganisasi dengan clean architecture dan menggunakan GetX untuk
state management.

## 📁 Struktur Folder

- `lib/core` — kode inti (helper, util, constants, dll)
- `lib/features/<feature>/data` — data layer (API, repository, model data)
- `lib/features/<feature>/domain` — domain layer (entity, usecase, repository abstract)
- `lib/features/<feature>/presentation` — UI, controller, dan logic presentasi

## 🚀 Menjalankan Project

1. Pastikan Flutter SDK sudah terinstall.
2. Install dependencies:
   ```
   flutter pub get
   ```
3. Jalankan aplikasi:
   ```
   flutter run
   ```

## 🛠️ Dependensi Utama

- [get](https://pub.dev/packages/get): State management, route management, dependency injection

## 🏠 Home Screen

Home screen menampilkan counter sederhana yang dikelola dengan GetX. Contoh implementasi dapat
ditemukan di:

- `lib/features/home/presentation/home_screen.dart`
- `lib/features/home/presentation/home_controller.dart`

## ✨ Catatan

- Struktur clean architecture memudahkan pengembangan fitur baru dan testing.
- Setiap fitur dipisahkan berdasarkan domain, data, dan presentation.

---

Dikembangkan dengan ❤️ oleh Abu Amar.
