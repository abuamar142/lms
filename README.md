<div align="center">
  
# 📚 LMS - Learning Management System

[![Flutter](https://img.shields.io/badge/Flutter-3.0+-02569B?style=flat-square&logo=flutter)](https://flutter.dev)
[![Dart](https://img.shields.io/badge/Dart-2.17+-0175C2?style=flat-square&logo=dart)](https://dart.dev)
[![GetX](https://img.shields.io/badge/GetX-4.6+-8B1538?style=flat-square)](https://pub.dev/packages/get)

**Aplikasi pembelajaran dengan Flutter, Clean Architecture & GetX**

</div>

---

## 🎯 Tentang

LMS adalah aplikasi pembelajaran yang dibangun dengan prinsip **Clean Architecture** untuk memastikan kode yang terstruktur, mudah dipelihara, dan dapat diuji. Aplikasi ini menggunakan **GetX** untuk state management yang efisien dan performa optimal.

## ✨ Fitur Utama

- 🏗️ **Clean Architecture** - Pemisahan yang jelas antara presentation, domain, dan data layer
- 🚀 **GetX State Management** - Performa optimal dengan sintaks yang sederhana
- 📱 **Responsive Design** - Mendukung berbagai ukuran layar
- 🎨 **Material Design 3** - Antarmuka modern dengan theme dinamis
- 📖 **Markdown Viewer** - Pembaca file markdown dengan styling yang indah
- 💾 **Local Storage** - Menyimpan pengaturan dan riwayat materi
- 🔤 **Font Customization** - Pilihan font dan ukuran yang dapat disesuaikan
- 🌙 **Dark/Light Mode** - Mode gelap dan terang
- 📂 **File Picker** - Mudah memilih file markdown dari storage
- 📋 **Recent Materials** - Akses cepat ke materi yang baru dibuka

## 📂 Struktur Proyek Clean Architecture

```
lib/
├── core/                     # Komponen inti aplikasi
│   ├── constants/            # Konstanta aplikasi
│   │   ├── app_constants.dart
│   │   └── app_styles.dart
│   ├── helpers/              # Helper functions
│   │   ├── storage_helper.dart
│   │   └── file_helper.dart
│   ├── themes/               # Tema aplikasi
│   │   └── app_theme.dart
│   └── utils/                # Utilitas umum
│       └── validation_helper.dart
│
└── features/                 # Fitur-fitur aplikasi (Clean Architecture)
    ├── material/             # Feature: Material Management
    │   ├── data/             # Data Layer
    │   │   ├── datasources/
    │   │   ├── models/
    │   │   └── repositories/
    │   └── domain/           # Domain Layer
    │       ├── entities/
    │       ├── repositories/
    │       └── usecases/
    │
    ├── home/                 # Feature: Home
    │   └── presentation/     # Presentation Layer
    │       ├── bindings/     # Dependency Injection
    │       ├── controllers/  # GetX Controllers
    │       ├── pages/        # UI Pages
    │       └── widgets/      # Reusable Widgets
    │
    └── settings/             # Feature: Settings
        └── domain/
            ├── entities/
            └── repositories/
```

## 🚀 Quick Start

### Prasyarat

- Flutter SDK (versi 3.0 atau lebih baru)
- Dart SDK (versi 2.17 atau lebih baru)
- Android Studio / VS Code dengan Flutter plugin

### Instalasi

```bash
# Clone repository
git clone https://github.com/abuamar142/lms.git
cd lms

# Install dependencies
flutter pub get

# Jalankan aplikasi
flutter run

# Build APK untuk release (ukuran optimal)
flutter build apk --release --split-per-abi
```

## 📦 Dependencies

| Package | Fungsi | Versi |
|---------|--------|-------|
| [get](https://pub.dev/packages/get) | State management & navigasi | ^4.7.2 |
| [flutter_markdown](https://pub.dev/packages/flutter_markdown) | Markdown viewer | ^0.7.7+1 |
| [file_picker](https://pub.dev/packages/file_picker) | File selection | ^10.2.0 |
| [shared_preferences](https://pub.dev/packages/shared_preferences) | Local storage | ^2.3.5 |
| [dio](https://pub.dev/packages/dio) | HTTP client | ^5.7.0 |
| [equatable](https://pub.dev/packages/equatable) | Value equality | ^2.0.7 |

## 🎨 Optimasi Ukuran Aplikasi

Aplikasi ini telah dioptimasi untuk ukuran yang minimal:

### Pengaturan Build
- **Code Shrinking**: Menghapus kode yang tidak digunakan
- **Resource Shrinking**: Menghapus resource yang tidak digunakan  
- **ProGuard**: Obfuscation dan optimasi
- **ABI Splitting**: APK terpisah per arsitektur untuk mengurangi ukuran download

### Best Practices yang Diterapkan
- Lazy loading dengan GetX bindings
- Asset optimization (hanya load font yang diperlukan)
- Efficient state management
- Minimal dependencies
- Tree-shaking untuk menghilangkan dead code

### Ukuran APK yang Dihasilkan
- **ARM64**: ~15-20 MB
- **ARMv7**: ~12-18 MB  
- **x86_64**: ~18-25 MB

## 🧪 Testing

```bash
# Jalankan unit tests
flutter test

# Analyze kode
flutter analyze

# Check dependencies yang outdated
flutter pub outdated
```

## 🤝 Kontribusi

1. Fork repository ini
2. Buat branch fitur baru (`git checkout -b fitur/AmazingFeature`)
3. Commit perubahan Anda (`git commit -m 'Menambahkan fitur amazing'`)
4. Push ke branch (`git push origin fitur/AmazingFeature`)
5. Buat Pull Request

### Code Style
Proyek ini menggunakan strict linting rules. Pastikan untuk:
- Menggunakan `const` constructors ketika memungkinkan
- Mengikuti naming conventions Dart
- Menambahkan trailing commas
- Menulis dokumentasi untuk public APIs

## 📄 Lisensi

MIT License - lihat file [LICENSE](LICENSE)

---

<div align="center">
<sub>Dibuat dengan ❤️ dan ☕ oleh <a href="https://github.com/abuamar">Abu Amar</a></sub>
</div>
