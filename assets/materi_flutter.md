# Pengenalan Flutter

Flutter adalah framework open-source yang dikembangkan oleh Google untuk membangun aplikasi mobile,
web, dan desktop dari satu basis kode (codebase) yang sama.

## Keunggulan Flutter

- **Hot Reload**: Perubahan kode dapat langsung dilihat tanpa restart aplikasi.
- **UI Konsisten**: Menggunakan widget sendiri, sehingga tampilan konsisten di berbagai platform.
- **Single Codebase**: Satu kode untuk Android, iOS, web, dan desktop.
- **Performa Tinggi**: Menggunakan engine rendering sendiri (Skia) sehingga performa mendekati
  native.

## Struktur Dasar Project Flutter

- `lib/main.dart`: Entry point aplikasi.
- `lib/`: Tempat utama source code aplikasi.
- `pubspec.yaml`: File konfigurasi dan dependensi project.

## Widget

Widget adalah elemen dasar dalam Flutter. Semua tampilan, layout, dan interaksi dibangun menggunakan
widget.

Contoh widget umum:

- `Text`, `Image`, `Container`, `Row`, `Column`, `Scaffold`, dll.

## Contoh Kode Sederhana

```dart
import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: const Text('Hello Flutter')),
        body: const Center(child: Text('Halo dunia!')),
      ),
    );
  }
}
```

## Dokumentasi Resmi

- [flutter.dev](https://flutter.dev)
- [pub.dev](https://pub.dev) — repositori package Flutter

---

_Dikembangkan dengan Flutter oleh Google._
