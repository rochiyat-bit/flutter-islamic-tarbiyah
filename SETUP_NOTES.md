# Setup Notes

## Catatan Penting untuk Setup

### 1. Font Arabic (Opsional)

Aplikasi ini sudah dikonfigurasi untuk mendukung font Arabic (Amiri). Namun, file font tidak disertakan dalam repository.

**Untuk menambahkan font Arabic:**

1. Download font Amiri dari:
   - [Google Fonts - Amiri](https://fonts.google.com/specimen/Amiri)
   - Atau dari sumber terpercaya lainnya

2. Buat folder struktur berikut:
   ```
   assets/
   └── fonts/
       ├── Amiri-Regular.ttf
       └── Amiri-Bold.ttf
   ```

3. Copy file font ke folder tersebut

**Atau**, jika tidak ingin menggunakan font Arabic kustom:

Hapus atau comment bagian fonts di `pubspec.yaml`:
```yaml
# fonts:
#   - family: Amiri
#     fonts:
#       - asset: assets/fonts/Amiri-Regular.ttf
#       - asset: assets/fonts/Amiri-Bold.ttf
#         weight: 700
```

### 2. Testing di Emulator/Device

Untuk menjalankan aplikasi:

```bash
# Install dependencies
flutter pub get

# Check for issues
flutter doctor

# Run app
flutter run

# Build for production
flutter build apk --release  # Android
flutter build ios --release  # iOS (macOS only)
```

### 3. Database Initialization

Database akan otomatis dibuat saat aplikasi pertama kali dijalankan, lengkap dengan data seed (24 materi pembelajaran).

Lokasi database:
- Android: `/data/data/com.example.islamic_tarbiyah/databases/`
- iOS: Application Documents Directory

### 4. Minimum Requirements

**Android:**
- minSdkVersion: 21 (Android 5.0 Lollipop)
- targetSdkVersion: 33 atau lebih tinggi

**iOS:**
- iOS 11.0 atau lebih tinggi

### 5. Known Issues & Solutions

#### Issue: Font tidak tampil
**Solution:** Pastikan file font sudah ada di folder `assets/fonts/` atau hapus konfigurasi font di pubspec.yaml

#### Issue: Database error saat pertama run
**Solution:** Uninstall aplikasi dan install ulang untuk re-initialize database

#### Issue: Hot reload tidak berfungsi setelah perubahan database
**Solution:** Restart aplikasi (hot restart) atau uninstall & reinstall

### 6. Development Tips

1. **Menambah Materi Baru:**
   - Edit file `lib/database/seed_data.dart`
   - Tambahkan entry baru di list `materials`
   - Uninstall aplikasi dan install ulang

2. **Mengubah Theme:**
   - Edit file `lib/utils/constants.dart`
   - Sesuaikan warna di `AppTheme` class

3. **Menambah Kategori:**
   - Edit file `lib/database/seed_data.dart`
   - Tambahkan entry baru di list `categories`
   - Update icon mapping di `AppConstants.categoryIcons`

### 7. Performance Tips

- Database sudah dioptimasi dengan indexing
- Images di-cache otomatis
- Lazy loading untuk list yang panjang
- Debouncing untuk search (500ms)

### 8. Troubleshooting

Jika ada masalah saat build:

```bash
# Clean build
flutter clean

# Get dependencies
flutter pub get

# Rebuild
flutter run
```

### 9. Testing Checklist

Sebelum deployment, pastikan test fitur berikut:

- [ ] Navigasi antar screen
- [ ] Database create & read
- [ ] Bookmark add & remove
- [ ] Notes create, read, delete
- [ ] Material completion toggle
- [ ] Search functionality
- [ ] Progress calculation
- [ ] Dark mode switch
- [ ] Pull to refresh
- [ ] Deep scrolling performance

### 10. Production Build Checklist

- [ ] Update app version di `pubspec.yaml`
- [ ] Update package name/bundle ID
- [ ] Setup app signing (Android/iOS)
- [ ] Test release build
- [ ] Prepare app screenshots
- [ ] Write store description
- [ ] Setup privacy policy (jika diperlukan)

---

## Quick Start Commands

```bash
# Clone & setup
git clone <repo-url>
cd flutter-islamic-tarbiyah
flutter pub get

# Run in development
flutter run

# Build for production
flutter build apk --release

# Analyze code
flutter analyze

# Format code
flutter format .

# Clean build artifacts
flutter clean
```

## Support

Jika mengalami masalah, pastikan:
1. Flutter SDK terinstall dengan benar (`flutter doctor`)
2. Semua dependencies terinstall (`flutter pub get`)
3. Device/emulator sudah running
4. Tidak ada port conflict

---

**Happy Coding! 🚀**
