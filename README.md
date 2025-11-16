# Islamic Tarbiyah App

Aplikasi Flutter untuk pembelajaran materi Pendidikan Islam (Islamic Tarbiyah) dengan fitur offline database.

## 📱 Tentang Aplikasi

Islamic Tarbiyah adalah aplikasi mobile yang dirancang untuk membantu umat Muslim mempelajari materi-materi pendidikan Islam secara terstruktur. Aplikasi ini menyediakan berbagai materi pembelajaran dalam kategori Akidah, Fiqih, Akhlaq, dan Sirah Nabawiyah, lengkap dengan fitur tracking progress, bookmark, dan catatan pribadi.

## ✨ Fitur Utama

### 1. **Offline Database**
- Semua materi tersimpan secara lokal menggunakan SQLite
- Tidak memerlukan koneksi internet untuk mengakses materi
- Data persistence yang handal

### 2. **Kategori Materi**
- **Akidah** - Materi tentang keimanan dan tauhid
- **Fiqih** - Materi tentang ibadah dan hukum Islam
- **Akhlaq** - Materi tentang akhlak dan adab Islami
- **Sirah** - Materi tentang sejarah Nabi Muhammad SAW

### 3. **Fitur Pembelajaran**
- Materi dengan format Markdown untuk tampilan yang rapi
- 3 tingkat kesulitan: Pemula, Menengah, dan Lanjut
- Estimasi waktu baca untuk setiap materi
- Reading timer untuk tracking waktu belajar

### 4. **Manajemen Materi**
- **Bookmark** - Simpan materi favorit untuk akses cepat
- **Notes** - Buat catatan pribadi untuk setiap materi
- **Mark as Completed** - Tandai materi yang sudah selesai dipelajari
- **Search** - Cari materi dengan kata kunci

### 5. **Progress Tracking**
- Dashboard statistik pembelajaran
- Progress per kategori
- Total waktu belajar
- Daftar materi yang telah diselesaikan

### 6. **UI/UX Modern**
- Material Design 3
- Islamic-themed color scheme (Teal & Gold)
- Dark mode support
- Smooth animations & transitions
- Responsive layout

## 🏗️ Arsitektur Aplikasi

### Folder Structure
```
lib/
├── main.dart                    # Entry point aplikasi
├── models/                      # Model classes
│   ├── category.dart
│   ├── material.dart
│   ├── bookmark.dart
│   ├── note.dart
│   └── progress.dart
├── database/                    # Database layer
│   ├── database_helper.dart    # SQLite operations
│   └── seed_data.dart          # Initial data
├── providers/                   # State management (Provider)
│   ├── material_provider.dart
│   ├── category_provider.dart
│   └── bookmark_provider.dart
├── screens/                     # UI Screens
│   ├── home_screen.dart
│   ├── category_list_screen.dart
│   ├── material_list_screen.dart
│   ├── material_detail_screen.dart
│   ├── bookmarks_screen.dart
│   ├── progress_screen.dart
│   └── search_screen.dart
├── widgets/                     # Reusable widgets
│   ├── category_card.dart
│   ├── material_card.dart
│   ├── progress_indicator.dart
│   └── custom_app_bar.dart
└── utils/                       # Utilities
    ├── constants.dart          # App constants & themes
    └── helpers.dart            # Helper functions
```

### Database Schema

#### Table: categories
| Column | Type | Description |
|--------|------|-------------|
| id | INTEGER PRIMARY KEY | Auto increment |
| name | TEXT | Nama kategori |
| icon | TEXT | Nama icon |
| order_index | INTEGER | Urutan tampilan |
| created_at | TEXT | Timestamp created |

#### Table: materials
| Column | Type | Description |
|--------|------|-------------|
| id | INTEGER PRIMARY KEY | Auto increment |
| category_id | INTEGER | Foreign key to categories |
| title | TEXT | Judul materi |
| content | TEXT | Konten materi (Markdown) |
| level | TEXT | Tingkat kesulitan |
| duration_minutes | INTEGER | Estimasi waktu baca |
| order_index | INTEGER | Urutan dalam kategori |
| is_completed | INTEGER | Status penyelesaian (0/1) |
| created_at | TEXT | Timestamp created |

#### Table: bookmarks
| Column | Type | Description |
|--------|------|-------------|
| id | INTEGER PRIMARY KEY | Auto increment |
| material_id | INTEGER | Foreign key to materials |
| created_at | TEXT | Timestamp created |

#### Table: notes
| Column | Type | Description |
|--------|------|-------------|
| id | INTEGER PRIMARY KEY | Auto increment |
| material_id | INTEGER | Foreign key to materials |
| content | TEXT | Isi catatan |
| created_at | TEXT | Timestamp created |
| updated_at | TEXT | Timestamp updated |

#### Table: progress
| Column | Type | Description |
|--------|------|-------------|
| id | INTEGER PRIMARY KEY | Auto increment |
| material_id | INTEGER | Foreign key to materials |
| completed_at | TEXT | Timestamp completion |
| reading_time_seconds | INTEGER | Total waktu baca |

## 🚀 Setup & Installation

### Prerequisites
- Flutter SDK (3.0.0 atau lebih tinggi)
- Dart SDK
- Android Studio / VS Code
- Android SDK (untuk Android)
- Xcode (untuk iOS, hanya di macOS)

### Langkah Instalasi

1. **Clone atau Download Repository**
```bash
git clone <repository-url>
cd flutter-islamic-tarbiyah
```

2. **Install Dependencies**
```bash
flutter pub get
```

3. **Jalankan Aplikasi**

Untuk development mode:
```bash
flutter run
```

Untuk release mode:
```bash
flutter run --release
```

4. **Build APK (Android)**
```bash
flutter build apk --release
```

5. **Build iOS (macOS only)**
```bash
flutter build ios --release
```

## 📦 Dependencies

Aplikasi ini menggunakan package-package berikut:

```yaml
dependencies:
  # State Management
  provider: ^6.1.1

  # Database
  sqflite: ^2.3.0
  path_provider: ^2.1.1

  # UI Components
  flutter_markdown: ^0.6.18
  font_awesome_flutter: ^10.6.0

  # Utilities
  intl: ^0.18.1
  shared_preferences: ^2.2.2
```

## 📚 Konten Materi

Aplikasi dilengkapi dengan 24+ materi pembelajaran yang mencakup:

### Akidah (6 materi)
- Pengenalan Tauhid
- Rukun Iman
- Syirik dan Bahayanya
- Asmaul Husna
- Iman kepada Hari Akhir
- Tanda-tanda Orang Munafik

### Fiqih (6 materi)
- Thaharah (Bersuci)
- Wudhu dan Tata Caranya
- Shalat Lima Waktu
- Zakat dan Jenisnya
- Puasa Ramadhan
- Adab Makan dan Minum

### Akhlaq (6 materi)
- Akhlak Kepada Allah
- Akhlak Kepada Orang Tua
- Kejujuran (Shidq)
- Sabar dan Syukur
- Rendah Hati (Tawadhu)
- Silaturahmi

### Sirah (6 materi)
- Kelahiran Nabi Muhammad SAW
- Turunnya Wahyu Pertama
- Hijrah ke Madinah
- Perang Badar
- Fathu Makkah
- Isra Mi'raj

## 🎨 Design System

### Color Palette

**Light Theme:**
- Primary: Teal 700 (#00796B)
- Secondary: Amber 600 (#FFB300)
- Background: Light Gray (#F5F5F5)

**Dark Theme:**
- Primary: Teal 400 (#26A69A)
- Secondary: Amber 400 (#FFCA28)
- Background: Dark Gray (#121212)

### Typography
- Font Family: Default system font
- Arabic Support: Amiri font (untuk ayat Al-Qur'an)

## 🔧 Development

### Code Style
- Mengikuti Flutter best practices
- Null safety enabled
- Clean code architecture
- Proper error handling
- Comprehensive comments

### Testing
```bash
# Run tests
flutter test

# Run tests with coverage
flutter test --coverage
```

### Linting
```bash
flutter analyze
```

## 📱 Supported Platforms
- ✅ Android (5.0 Lollipop dan lebih tinggi)
- ✅ iOS (11.0 dan lebih tinggi)

## 🤝 Contributing

Kontribusi sangat diterima! Silakan:
1. Fork repository
2. Buat feature branch (`git checkout -b feature/AmazingFeature`)
3. Commit changes (`git commit -m 'Add some AmazingFeature'`)
4. Push ke branch (`git push origin feature/AmazingFeature`)
5. Buat Pull Request

## 📄 License

Aplikasi ini dibuat untuk tujuan edukasi dan dakwah Islam.

## 👥 Credits

Developed with ❤️ for the Muslim Ummah

## 📞 Support

Jika ada pertanyaan atau masalah, silakan:
- Buat issue di repository
- Kontak developer

## 🔮 Future Enhancements

Rencana pengembangan selanjutnya:
- [ ] Audio materi (podcast)
- [ ] Quiz untuk setiap kategori
- [ ] Sertifikat penyelesaian
- [ ] Reminder untuk belajar
- [ ] Sharing ke social media
- [ ] Multi-language support
- [ ] Cloud sync
- [ ] Materi tambahan dari ulama

---

**Barakallahu fiikum** 🌙

