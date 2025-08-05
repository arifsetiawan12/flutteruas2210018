# Aplikasi QR Code Mahasiswa

Aplikasi Flutter untuk mengelola data mahasiswa menggunakan QR Code dengan integrasi API Laravel.

## Fitur Utama

### 1. Generate QR Code
- Form input untuk nama mahasiswa dan nomor BP
- Generate QR code yang berisi data mahasiswa dalam format JSON
- QR code dapat di-scan untuk menambahkan data ke database

### 2. Scan QR Code
- Scanner kamera untuk membaca QR code
- Otomatis mengirim data ke API Laravel
- Navigasi otomatis ke halaman daftar mahasiswa setelah scan berhasil
- Fitur flash dan switch kamera

### 3. Daftar Mahasiswa
- Menampilkan semua data mahasiswa dari database
- Fitur refresh untuk memperbarui data
- Fitur hapus data mahasiswa
- Loading state dan error handling

## Struktur Proyek

```
lib/
├── main.dart                 # Entry point aplikasi
├── models/
│   └── student.dart         # Model data mahasiswa
├── services/
│   └── api_service.dart     # Service untuk API calls
└── screens/
    ├── main_screen.dart     # Halaman utama dengan bottom navigation
    ├── qr_generator_screen.dart  # Halaman generate QR
    ├── qr_scanner_screen.dart    # Halaman scan QR
    └── student_list_screen.dart  # Halaman daftar mahasiswa
```

## Dependencies

```yaml
dependencies:
  flutter:
    sdk: flutter
  cupertino_icons: ^1.0.8
  qr_flutter: ^4.1.0        # Generate QR Code
  mobile_scanner: ^3.5.6    # Scan QR Code
  http: ^1.1.0              # HTTP requests
```

## API Endpoints

Aplikasi menggunakan API Laravel dengan endpoint:
- `GET /api/uas2210018` - Mengambil semua data mahasiswa
- `POST /api/uas2210018` - Menambah data mahasiswa baru
- `GET /api/uas2210018/{id}` - Mengambil data mahasiswa berdasarkan ID
- `PUT /api/uas2210018/{id}` - Update data mahasiswa
- `DELETE /api/uas2210018/{id}` - Hapus data mahasiswa

## Cara Penggunaan

### 1. Generate QR Code
1. Buka tab "Generate QR"
2. Masukkan nama mahasiswa dan nomor BP
3. Tekan tombol "Generate QR Code"
4. QR code akan muncul dengan data mahasiswa

### 2. Scan QR Code
1. Buka tab "Scan QR"
2. Arahkan kamera ke QR code yang sudah dibuat
3. Data akan otomatis dikirim ke API
4. Aplikasi akan berpindah ke tab "Daftar" setelah berhasil

### 3. Lihat Daftar Mahasiswa
1. Buka tab "Daftar"
2. Data mahasiswa akan ditampilkan dalam bentuk list
3. Gunakan tombol refresh untuk memperbarui data
4. Tekan menu 3 titik untuk menghapus data

## Setup dan Instalasi

### Prerequisites
- Flutter SDK
- Android Studio / VS Code
- Laravel backend dengan API yang sudah disiapkan

### Langkah Instalasi
1. Clone repository ini
2. Jalankan `flutter pub get` untuk menginstall dependencies
3. Pastikan backend Laravel sudah berjalan di `http://127.0.0.1:8000`
4. Jalankan `flutter run` untuk menjalankan aplikasi

## Troubleshooting

### Layar Hitam
- Pastikan semua dependencies sudah terinstall dengan benar
- Cek apakah ada error di console
- Restart aplikasi jika diperlukan

### Error API
- Pastikan backend Laravel sudah berjalan
- Cek URL API di `lib/services/api_service.dart`
- Pastikan format response API sesuai dengan yang diharapkan

### Permission Kamera
- Pastikan aplikasi memiliki izin untuk mengakses kamera
- Untuk Android, tambahkan permission di `android/app/src/main/AndroidManifest.xml`

## Teknologi yang Digunakan

- **Frontend**: Flutter
- **Backend**: Laravel
- **Database**: MySQL/PostgreSQL
- **QR Code**: qr_flutter package
- **Scanner**: mobile_scanner package
- **HTTP Client**: http package

## Kontribusi

Proyek ini dibuat untuk keperluan UAS mata kuliah tertentu.

## Lisensi

Proyek ini bersifat edukasi dan tidak untuk komersial.
