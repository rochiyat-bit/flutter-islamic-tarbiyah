import '../models/category.dart';
import '../models/material.dart' as model;

class SeedData {
  final List<Category> categories = [
    Category(
      id: 1,
      name: 'Akidah',
      icon: 'book',
      orderIndex: 1,
      createdAt: DateTime.now().toIso8601String(),
    ),
    Category(
      id: 2,
      name: 'Fiqih',
      icon: 'prayer',
      orderIndex: 2,
      createdAt: DateTime.now().toIso8601String(),
    ),
    Category(
      id: 3,
      name: 'Akhlaq',
      icon: 'heart',
      orderIndex: 3,
      createdAt: DateTime.now().toIso8601String(),
    ),
    Category(
      id: 4,
      name: 'Sirah',
      icon: 'history',
      orderIndex: 4,
      createdAt: DateTime.now().toIso8601String(),
    ),
  ];

  final List<model.Material> materials = [
    // AKIDAH Materials (Category 1)
    model.Material(
      id: 1,
      categoryId: 1,
      title: 'Pengenalan Tauhid',
      content: '''# Pengenalan Tauhid

## Pengertian Tauhid

Tauhid berasal dari kata "wahhada" yang berarti mengesakan. Tauhid adalah mengesakan Allah SWT dalam segala hal yang menjadi kekhususan-Nya.

## Jenis-jenis Tauhid

### 1. Tauhid Rububiyyah
Meyakini bahwa Allah adalah satu-satunya Rabb (Pencipta, Pemilik, dan Pengatur) alam semesta.

### 2. Tauhid Uluhiyyah
Meyakini bahwa Allah adalah satu-satunya yang berhak diibadahi.

### 3. Tauhid Asma wa Sifat
Menetapkan nama-nama dan sifat-sifat Allah sebagaimana yang telah ditetapkan oleh Allah dan Rasul-Nya.

## Pentingnya Tauhid

Tauhid adalah fondasi utama dalam Islam. Tanpa tauhid yang benar, seluruh amal ibadah tidak akan diterima oleh Allah SWT.

> "Dan Aku tidak menciptakan jin dan manusia melainkan supaya mereka beribadah kepada-Ku." (QS. Adh-Dhariyat: 56)
''',
      level: 'Pemula',
      durationMinutes: 15,
      orderIndex: 1,
      createdAt: DateTime.now().toIso8601String(),
    ),
    model.Material(
      id: 2,
      categoryId: 1,
      title: 'Rukun Iman',
      content: '''# Rukun Iman

## Pengertian

Rukun Iman adalah pokok-pokok kepercayaan yang wajib diyakini oleh setiap muslim.

## Enam Rukun Iman

### 1. Iman kepada Allah
Meyakini keberadaan Allah SWT sebagai Tuhan Yang Maha Esa.

### 2. Iman kepada Malaikat
Percaya akan keberadaan malaikat sebagai makhluk Allah yang taat.

### 3. Iman kepada Kitab-kitab Allah
Meyakini kitab-kitab yang diturunkan Allah kepada para Rasul-Nya.

### 4. Iman kepada Rasul-rasul Allah
Percaya kepada para utusan Allah yang membawa risalah kebenaran.

### 5. Iman kepada Hari Akhir
Meyakini adanya kehidupan setelah kematian dan hari pembalasan.

### 6. Iman kepada Qada dan Qadar
Percaya bahwa segala sesuatu terjadi atas kehendak dan takdir Allah.

## Dalil

> "Rasulullah bersabda: Iman adalah engkau beriman kepada Allah, malaikat-malaikat-Nya, kitab-kitab-Nya, rasul-rasul-Nya, dan hari akhir, serta beriman kepada takdir yang baik dan yang buruk." (HR. Muslim)
''',
      level: 'Pemula',
      durationMinutes: 20,
      orderIndex: 2,
      createdAt: DateTime.now().toIso8601String(),
    ),
    model.Material(
      id: 3,
      categoryId: 1,
      title: 'Syirik dan Bahayanya',
      content: '''# Syirik dan Bahayanya

## Pengertian Syirik

Syirik adalah menyekutukan Allah dengan sesuatu yang lain, baik dalam ibadah, ketaatan, maupun keyakinan.

## Jenis-jenis Syirik

### 1. Syirik Akbar (Besar)
- Menyembah selain Allah
- Berdoa kepada selain Allah
- Menyembelih untuk selain Allah
- Berkeyakinan ada yang mengatur alam selain Allah

### 2. Syirik Ashgar (Kecil)
- Riya' (pamer dalam beribadah)
- Sumpah dengan nama selain Allah
- Menggantungkan jimat atau benda keberuntungan

## Bahaya Syirik

Syirik adalah dosa yang paling besar dan tidak akan diampuni kecuali dengan taubat.

> "Sesungguhnya Allah tidak akan mengampuni dosa syirik, dan Dia mengampuni segala dosa yang selain dari (syirik) itu, bagi siapa yang dikehendaki-Nya." (QS. An-Nisa: 48)

## Cara Menghindari Syirik

1. Mempelajari tauhid dengan benar
2. Ikhlas dalam beribadah
3. Bertawakkal hanya kepada Allah
4. Menjauhi bid'ah dan khurafat
''',
      level: 'Menengah',
      durationMinutes: 25,
      orderIndex: 3,
      createdAt: DateTime.now().toIso8601String(),
    ),
    model.Material(
      id: 4,
      categoryId: 1,
      title: 'Asmaul Husna',
      content: '''# Asmaul Husna

## Pengertian

Asmaul Husna adalah nama-nama Allah yang baik dan sempurna, mencerminkan sifat-sifat keagungan-Nya.

## Beberapa Asmaul Husna dan Maknanya

1. **Ar-Rahman** - Yang Maha Pengasih
2. **Ar-Rahim** - Yang Maha Penyayang
3. **Al-Malik** - Yang Maha Merajai
4. **Al-Quddus** - Yang Maha Suci
5. **As-Salam** - Yang Maha Sejahtera
6. **Al-Mu'min** - Yang Maha Memberi Keamanan
7. **Al-Aziz** - Yang Maha Perkasa
8. **Al-Khaliq** - Yang Maha Pencipta
9. **Al-'Alim** - Yang Maha Mengetahui
10. **As-Sami'** - Yang Maha Mendengar

## Keutamaan Menghafal Asmaul Husna

> "Allah mempunyai sembilan puluh sembilan nama, seratus kurang satu. Barangsiapa yang menghafalnya akan masuk surga." (HR. Bukhari dan Muslim)

## Adab dalam Mempelajari Asmaul Husna

1. Memahami makna setiap nama
2. Mengamalkan dalam kehidupan
3. Berdo'a dengan menyebut nama-nama Allah
4. Meneladani sifat-sifat yang dapat diteladani
''',
      level: 'Pemula',
      durationMinutes: 30,
      orderIndex: 4,
      createdAt: DateTime.now().toIso8601String(),
    ),
    model.Material(
      id: 5,
      categoryId: 1,
      title: 'Iman kepada Hari Akhir',
      content: '''# Iman kepada Hari Akhir

## Pengertian

Iman kepada Hari Akhir adalah meyakini dengan sepenuh hati bahwa kehidupan di dunia ini akan berakhir dan akan ada kehidupan abadi di akhirat.

## Peristiwa-peristiwa Hari Akhir

### 1. Tanda-tanda Kiamat
- Tanda kecil: merebaknya fitnah, banyak peperangan
- Tanda besar: munculnya Dajjal, turunnya Isa AS, keluarnya Ya'juj Ma'juj

### 2. Kematian
Setiap makhluk pasti akan merasakan kematian.

### 3. Alam Barzakh
Kehidupan di alam kubur setelah kematian hingga hari kebangkitan.

### 4. Hari Kebangkitan
Semua manusia akan dibangkitkan dari kubur.

### 5. Mahsyar
Tempat berkumpulnya semua makhluk untuk dihisab.

### 6. Hisab dan Mizan
Penghitungan amal dan penimbangan dengan timbangan yang adil.

### 7. Surga dan Neraka
Balasan kekal bagi orang beriman dan orang kafir.

## Hikmah Beriman kepada Hari Akhir

1. Mendorong berbuat kebaikan
2. Mencegah dari perbuatan dosa
3. Memberikan penghiburan di saat kesulitan
4. Menjadikan hidup lebih bermakna
''',
      level: 'Menengah',
      durationMinutes: 25,
      orderIndex: 5,
      createdAt: DateTime.now().toIso8601String(),
    ),

    // FIQIH Materials (Category 2)
    model.Material(
      id: 6,
      categoryId: 2,
      title: 'Thaharah (Bersuci)',
      content: '''# Thaharah (Bersuci)

## Pengertian

Thaharah adalah bersuci dari hadats dan najis sebagai syarat sahnya ibadah.

## Macam-macam Najis

### 1. Najis Mukhaffafah (Ringan)
- Air kencing bayi laki-laki yang belum makan selain ASI
- Cara membersihkan: memercikkan air

### 2. Najis Mutawassithah (Sedang)
- Darah, nanah, air kencing manusia
- Cara membersihkan: dibasuh dengan air hingga hilang

### 3. Najis Mughalladzah (Berat)
- Najis anjing dan babi
- Cara membersihkan: dibasuh 7 kali, salah satunya dengan tanah

## Macam-macam Air

### 1. Air Muthlaq (Suci dan Mensucikan)
Air yang masih dalam keadaan asli: air hujan, sungai, laut, sumur

### 2. Air Musta'mal (Suci tapi Tidak Mensucikan)
Air yang sudah digunakan untuk bersuci

### 3. Air Mutanajjis (Tidak Suci)
Air yang terkena najis dan berubah salah satu sifatnya

## Cara Bersuci

1. **Wudhu** - untuk hadats kecil
2. **Mandi** - untuk hadats besar
3. **Tayammum** - pengganti wudhu/mandi saat tidak ada air
''',
      level: 'Pemula',
      durationMinutes: 20,
      orderIndex: 1,
      createdAt: DateTime.now().toIso8601String(),
    ),
    model.Material(
      id: 7,
      categoryId: 2,
      title: 'Wudhu dan Tata Caranya',
      content: '''# Wudhu dan Tata Caranya

## Pengertian Wudhu

Wudhu adalah bersuci dari hadats kecil dengan menggunakan air pada anggota tubuh tertentu dengan cara tertentu pula.

## Syarat Wudhu

1. Islam
2. Berakal
3. Mumayyiz (dapat membedakan)
4. Air suci dan mensucikan
5. Tidak ada penghalang sampainya air ke kulit

## Rukun Wudhu

1. Niat
2. Membasuh muka
3. Membasuh kedua tangan sampai siku
4. Mengusap sebagian kepala
5. Membasuh kedua kaki sampai mata kaki
6. Tertib (berurutan)

## Sunnah Wudhu

1. Membaca basmalah
2. Membasuh kedua telapak tangan
3. Berkumur-kumur
4. Menghirup air ke hidung
5. Mengusap seluruh kepala
6. Mengusap kedua telinga
7. Mendahulukan anggota kanan

## Tata Cara Wudhu

1. Niat dalam hati
2. Membaca basmalah
3. Membasuh kedua telapak tangan 3 kali
4. Berkumur dan membersihkan hidung 3 kali
5. Membasuh muka 3 kali
6. Membasuh tangan kanan dan kiri hingga siku, masing-masing 3 kali
7. Mengusap kepala 1 kali
8. Mengusap kedua telinga 1 kali
9. Membasuh kaki kanan dan kiri hingga mata kaki, masing-masing 3 kali

## Hal-hal yang Membatalkan Wudhu

1. Keluar sesuatu dari dua jalan (qubul dan dubur)
2. Hilang akal (tidur, pingsan, mabuk, gila)
3. Bersentuhan kulit laki-laki dan perempuan bukan mahram
4. Menyentuh kemaluan dengan telapak tangan
''',
      level: 'Pemula',
      durationMinutes: 15,
      orderIndex: 2,
      createdAt: DateTime.now().toIso8601String(),
    ),
    model.Material(
      id: 8,
      categoryId: 2,
      title: 'Shalat Lima Waktu',
      content: '''# Shalat Lima Waktu

## Pengertian

Shalat adalah ibadah yang tersusun dari beberapa perkataan dan perbuatan yang dimulai dengan takbir dan diakhiri dengan salam.

## Lima Waktu Shalat

### 1. Shalat Subuh (2 rakaat)
- Waktu: terbit fajar hingga matahari terbit
- Sunnah Rawatib: 2 rakaat sebelum

### 2. Shalat Dhuhur (4 rakaat)
- Waktu: matahari tergelincir hingga Ashar
- Sunnah Rawatib: 4 rakaat sebelum, 2 rakaat sesudah

### 3. Shalat Ashar (4 rakaat)
- Waktu: bayangan sama panjang dengan benda hingga maghrib
- Sunnah Rawatib: tidak ada

### 4. Shalat Maghrib (3 rakaat)
- Waktu: matahari terbenam hingga hilang mega merah
- Sunnah Rawatib: 2 rakaat sesudah

### 5. Shalat Isya (4 rakaat)
- Waktu: hilang mega merah hingga tengah malam
- Sunnah Rawatib: 2 rakaat sesudah

## Syarat Wajib Shalat

1. Islam
2. Berakal
3. Baligh
4. Suci dari haid dan nifas

## Syarat Sah Shalat

1. Suci dari hadats dan najis
2. Menutup aurat
3. Menghadap kiblat
4. Masuk waktu
5. Mengetahui rukun dan tertib shalat

## Keutamaan Shalat

> "Shalat adalah tiang agama, barangsiapa yang menegakkannya maka ia telah menegakkan agama. Barangsiapa yang meninggalkannya maka ia telah meruntuhkan agama." (HR. Baihaqi)
''',
      level: 'Pemula',
      durationMinutes: 25,
      orderIndex: 3,
      createdAt: DateTime.now().toIso8601String(),
    ),
    model.Material(
      id: 9,
      categoryId: 2,
      title: 'Zakat dan Jenisnya',
      content: '''# Zakat dan Jenisnya

## Pengertian Zakat

Zakat adalah harta tertentu yang wajib dikeluarkan oleh orang yang beragama Islam dan diberikan kepada golongan yang berhak menerimanya.

## Jenis-jenis Zakat

### 1. Zakat Fitrah
- Wajib dikeluarkan pada bulan Ramadhan
- Besaran: 3.5 liter atau 2.5 kg makanan pokok
- Waktu: boleh dari awal Ramadhan, wajib sebelum shalat Idul Fitri

### 2. Zakat Maal (Harta)
Meliputi:
- **Zakat Emas dan Perak**: Nisab 85 gram emas, zakat 2.5%
- **Zakat Perdagangan**: Nisab setara 85 gram emas, zakat 2.5%
- **Zakat Pertanian**: Nisab 653 kg, zakat 5-10%
- **Zakat Peternakan**: nisab dan kadar berbeda tiap jenis

## Syarat Wajib Zakat

1. Islam
2. Merdeka
3. Memiliki nisab
4. Harta tersebut adalah milik penuh
5. Mencapai haul (1 tahun hijriah)

## 8 Golongan Penerima Zakat

1. Fakir - tidak memiliki harta dan tenaga
2. Miskin - memiliki harta tapi tidak cukup
3. Amil - pengurus zakat
4. Muallaf - yang baru masuk Islam
5. Riqab - budak yang ingin memerdekakan diri
6. Gharim - orang yang berhutang
7. Fisabilillah - orang yang berjuang di jalan Allah
8. Ibnu Sabil - musafir yang kehabisan bekal

## Hikmah Zakat

1. Membersihkan harta dan jiwa
2. Menolong yang membutuhkan
3. Mengurangi kesenjangan sosial
4. Mensyukuri nikmat Allah
''',
      level: 'Menengah',
      durationMinutes: 30,
      orderIndex: 4,
      createdAt: DateTime.now().toIso8601String(),
    ),
    model.Material(
      id: 10,
      categoryId: 2,
      title: 'Puasa Ramadhan',
      content: '''# Puasa Ramadhan

## Pengertian

Puasa adalah menahan diri dari segala sesuatu yang membatalkan puasa mulai terbit fajar hingga terbenam matahari dengan niat ibadah.

## Syarat Wajib Puasa

1. Islam
2. Baligh
3. Berakal
4. Mampu
5. Mukim (tidak safar)
6. Wanita suci dari haid dan nifas

## Rukun Puasa

1. Niat
2. Menahan diri dari hal-hal yang membatalkan puasa

## Hal yang Membatalkan Puasa

1. Makan dan minum dengan sengaja
2. Muntah dengan sengaja
3. Keluar mani dengan sengaja
4. Haid dan nifas
5. Murtad

## Sunnah-sunnah Puasa

1. Makan sahur
2. Menyegerakan berbuka
3. Berbuka dengan kurma atau air
4. Memperbanyak sedekah
5. Membaca Al-Qur'an
6. I'tikaf di 10 hari terakhir
7. Mencari Lailatul Qadar

## Keutamaan Puasa Ramadhan

> "Barangsiapa yang berpuasa Ramadhan karena iman dan mengharap pahala, maka diampuni dosanya yang telah lalu." (HR. Bukhari dan Muslim)

## Hikmah Puasa

1. Meningkatkan ketakwaan
2. Melatih kesabaran
3. Merasakan penderitaan fakir miskin
4. Menjaga kesehatan
5. Mengendalikan hawa nafsu
''',
      level: 'Pemula',
      durationMinutes: 20,
      orderIndex: 5,
      createdAt: DateTime.now().toIso8601String(),
    ),

    // AKHLAQ Materials (Category 3)
    model.Material(
      id: 11,
      categoryId: 3,
      title: 'Akhlak Kepada Allah',
      content: '''# Akhlak Kepada Allah

## Pengertian

Akhlak kepada Allah adalah sikap dan perilaku yang harus ditunjukkan oleh seorang muslim sebagai bentuk penghambaan kepada Allah SWT.

## Bentuk-bentuk Akhlak Kepada Allah

### 1. Iman dan Tauhid
Meyakini keesaan Allah dengan sepenuh hati.

### 2. Taat dan Patuh
Melaksanakan semua perintah-Nya dan menjauhi larangan-Nya.

### 3. Ikhlas
Beribadah hanya karena Allah, bukan untuk pujian makhluk.

### 4. Khauf (Takut)
Takut akan azab dan murka Allah.

### 5. Raja' (Harap)
Mengharap rahmat dan ampunan Allah.

### 6. Tawakkal
Berserah diri kepada Allah setelah berusaha maksimal.

### 7. Syukur
Mensyukuri segala nikmat yang diberikan Allah.

### 8. Sabar
Tabah dalam menghadapi cobaan dan ujian.

### 9. Ridha
Menerima dengan lapang dada segala ketentuan Allah.

### 10. Dzikir
Selalu mengingat Allah dalam setiap keadaan.

## Dalil

> "Dan tidaklah Aku ciptakan jin dan manusia melainkan agar mereka beribadah kepada-Ku." (QS. Adh-Dhariyat: 56)

## Cara Menerapkan

1. Melaksanakan shalat 5 waktu tepat waktu
2. Membaca Al-Qur'an setiap hari
3. Berdoa dan berdzikir
4. Menjauhi segala yang diharamkan
5. Selalu berusaha meningkatkan kualitas ibadah
''',
      level: 'Pemula',
      durationMinutes: 20,
      orderIndex: 1,
      createdAt: DateTime.now().toIso8601String(),
    ),
    model.Material(
      id: 12,
      categoryId: 3,
      title: 'Akhlak Kepada Orang Tua',
      content: '''# Akhlak Kepada Orang Tua

## Kedudukan Orang Tua dalam Islam

Orang tua memiliki kedudukan yang sangat tinggi dalam Islam. Berbakti kepada mereka adalah perintah yang disejajarkan dengan tauhid.

## Bentuk Birrul Walidain (Berbakti kepada Orang Tua)

### 1. Menaati Perintah
Selama tidak bertentangan dengan syariat Islam.

### 2. Berkata dengan Lemah Lembut
> "Maka sekali-kali janganlah kamu mengatakan kepada keduanya perkataan 'ah' dan janganlah kamu membentak mereka, dan ucapkanlah kepada mereka perkataan yang mulia." (QS. Al-Isra: 23)

### 3. Merendahkan Diri
Menunjukkan sikap hormat dan rendah hati.

### 4. Mendoakan
Selalu mendoakan kebaikan untuk orang tua, hidup maupun mati.

### 5. Membantu dan Melayani
Memenuhi kebutuhan dan meringankan beban mereka.

### 6. Berbuat Baik kepada Kerabat
Menyambung silaturahmi dengan keluarga dan teman orang tua.

## Larangan terhadap Orang Tua

1. Membangkang dan durhaka
2. Menyakiti hati mereka
3. Meninggikan suara
4. Menatap dengan tajam
5. Berjalan mendahului tanpa izin

## Keutamaan Berbakti kepada Orang Tua

> "Ridha Allah tergantung pada ridha orang tua, dan murka Allah tergantung pada murka orang tua." (HR. Tirmidzi)

## Berbakti kepada Orang Tua Setelah Wafat

1. Mendoakan mereka
2. Melaksanakan wasiat yang baik
3. Menyambung silaturahmi dengan kerabat
4. Menghormati teman-teman mereka
5. Bersedekah atas nama mereka
''',
      level: 'Pemula',
      durationMinutes: 18,
      orderIndex: 2,
      createdAt: DateTime.now().toIso8601String(),
    ),
    model.Material(
      id: 13,
      categoryId: 3,
      title: 'Kejujuran (Shidq)',
      content: '''# Kejujuran (Shidq)

## Pengertian

Shidq adalah keselarasan antara berita dengan kenyataan, atau keselarasan antara yang tersimpan dalam hati dengan yang diucapkan.

## Macam-macam Kejujuran

### 1. Jujur dalam Perkataan
Berkata sesuai dengan kenyataan, tidak berbohong.

### 2. Jujur dalam Niat
Ikhlas dalam beramal, tidak riya'.

### 3. Jujur dalam Bertekad
Memiliki niat yang kuat untuk melakukan kebaikan.

### 4. Jujur dalam Perbuatan
Konsisten antara ucapan dan tindakan.

## Keutamaan Kejujuran

> "Sesungguhnya kejujuran itu membawa kepada kebaikan, dan kebaikan itu membawa ke surga." (HR. Bukhari dan Muslim)

## Bahaya Dusta (Kidzb)

1. Kehilangan kepercayaan
2. Merusak hubungan sosial
3. Membuat pelakunya masuk neraka
4. Menghilangkan keberkahan

> "Jauhilah dusta, karena dusta itu membawa kepada kejahatan, dan kejahatan itu membawa ke neraka." (HR. Bukhari dan Muslim)

## Cara Melatih Kejujuran

1. Selalu ingat bahwa Allah Maha Melihat
2. Membiasakan berkata benar sejak kecil
3. Berani mengakui kesalahan
4. Konsisten antara ucapan dan perbuatan
5. Bergaul dengan orang-orang jujur

## Contoh Kejujuran Nabi Muhammad SAW

1. Mendapat gelar Al-Amin (yang terpercaya)
2. Jujur dalam berdagang
3. Menepati janji meski kepada musuh
4. Mengakui kesalahan jika ada
''',
      level: 'Pemula',
      durationMinutes: 15,
      orderIndex: 3,
      createdAt: DateTime.now().toIso8601String(),
    ),
    model.Material(
      id: 14,
      categoryId: 3,
      title: 'Sabar dan Syukur',
      content: '''# Sabar dan Syukur

## Pengertian Sabar

Sabar adalah menahan diri dari keluhan, kekesalan, dan keputusasaan ketika menghadapi kesulitan atau musibah.

## Macam-macam Sabar

### 1. Sabar dalam Ketaatan
Istiqamah dalam beribadah meski berat.

### 2. Sabar dalam Menjauhi Maksiat
Menahan diri dari perbuatan dosa.

### 3. Sabar dalam Menghadapi Musibah
Tabah ketika ditimpa kesulitan.

## Keutamaan Sabar

> "Sesungguhnya Allah bersama orang-orang yang sabar." (QS. Al-Baqarah: 153)

> "Dan berikanlah berita gembira kepada orang-orang yang sabar, (yaitu) orang-orang yang apabila ditimpa musibah, mereka mengucapkan: 'Inna lillahi wa inna ilaihi raaji'uun'." (QS. Al-Baqarah: 155-156)

## Pengertian Syukur

Syukur adalah berterima kasih kepada Allah atas segala nikmat yang diberikan dengan hati, lisan, dan perbuatan.

## Cara Bersyukur

### 1. Dengan Hati
Mengakui bahwa segala nikmat berasal dari Allah.

### 2. Dengan Lisan
Mengucapkan hamdalah dan pujian kepada Allah.

### 3. Dengan Perbuatan
Menggunakan nikmat sesuai perintah Allah.

## Keutamaan Syukur

> "Jika kamu bersyukur, pasti Kami akan menambah (nikmat) kepadamu." (QS. Ibrahim: 7)

## Hubungan Sabar dan Syukur

Sabar dan syukur adalah dua sisi mata uang kehidupan muslim:
- **Sabar** ketika ditimpa kesulitan
- **Syukur** ketika mendapat nikmat

Keduanya membawa kepada ridha Allah dan kebahagiaan hakiki.
''',
      level: 'Menengah',
      durationMinutes: 20,
      orderIndex: 4,
      createdAt: DateTime.now().toIso8601String(),
    ),
    model.Material(
      id: 15,
      categoryId: 3,
      title: 'Rendah Hati (Tawadhu)',
      content: '''# Rendah Hati (Tawadhu')

## Pengertian

Tawadhu' adalah sikap rendah hati, tidak sombong, dan tidak merasa lebih baik dari orang lain.

## Ciri-ciri Orang yang Tawadhu'

1. Tidak membanggakan diri
2. Mau mendengarkan nasihat
3. Menghargai orang lain
4. Tidak meremehkan siapapun
5. Mau mengakui kesalahan
6. Tidak mencari pujian

## Keutamaan Tawadhu'

> "Barangsiapa yang merendahkan diri karena Allah, maka Allah akan mengangkat derajatnya." (HR. Muslim)

> "Tidak akan masuk surga orang yang di dalam hatinya terdapat kesombongan meskipun sebesar biji sawi." (HR. Muslim)

## Lawan Tawadhu': Takabbur (Sombong)

Takabbur adalah sifat merasa diri lebih baik dari orang lain dan menolak kebenaran.

### Bahaya Takabbur:
1. Menghalangi masuk surga
2. Merusak amal kebaikan
3. Dijauhi oleh orang lain
4. Mendapat murka Allah

## Cara Melatih Tawadhu'

1. Mengingat bahwa semua manusia sama di hadapan Allah
2. Merenungkan asal kejadian manusia (tanah)
3. Bergaul dengan berbagai kalangan
4. Mau belajar dari siapapun
5. Melayani orang lain
6. Selalu berdoa memohon dijaga dari sifat sombong

## Contoh Tawadhu' Rasulullah SAW

1. Makan bersama para sahabat di atas tikar
2. Menerima undangan budak
3. Melayani keluarga di rumah
4. Berjalan di tengah para sahabat, bukan di depan
5. Tidak suka dipuji berlebihan
''',
      level: 'Menengah',
      durationMinutes: 18,
      orderIndex: 5,
      createdAt: DateTime.now().toIso8601String(),
    ),

    // SIRAH Materials (Category 4)
    model.Material(
      id: 16,
      categoryId: 4,
      title: 'Kelahiran Nabi Muhammad SAW',
      content: '''# Kelahiran Nabi Muhammad SAW

## Silsilah Nabi Muhammad

Muhammad bin Abdullah bin Abdul Muthalib bin Hasyim bin Abdu Manaf bin Qushai bin Kilab bin Murrah bin Ka'ab bin Luay bin Ghalib bin Fahr bin Malik bin An-Nadhr bin Kinanah.

## Kelahiran

- **Tanggal**: 12 Rabiul Awal tahun Gajah (571 M)
- **Tempat**: Makkah Al-Mukarramah
- **Kondisi**: Yatim (ayah wafat sebelum beliau lahir)

## Masa Kecil

### Dalam Asuhan Halimah As-Sa'diyah
- Disusui oleh Halimah dari Bani Sa'd
- Tumbuh di padang pasir yang bersih
- Mengalami peristiwa belah dada

### Kembali ke Ibunda
- Usia 2 tahun kembali ke Makkah
- Ibunda (Aminah) wafat saat beliau berusia 6 tahun

### Dalam Asuhan Kakek dan Paman
- Diasuh Abdul Muthalib (kakek) hingga usia 8 tahun
- Setelah kakek wafat, diasuh Abu Thalib (paman)

## Keistimewaan Sejak Kecil

1. Terlindung dari perbuatan jahiliyah
2. Tidak pernah menyembah berhala
3. Dikenal jujur dan amanah
4. Memiliki akhlak yang mulia
5. Dijaga oleh Allah dari kejahatan

## Masa Remaja

- Bekerja sebagai penggembala kambing
- Membantu paman berdagang
- Ikut dalam perang Fijar
- Bergabung dengan Hilful Fudhul (perkumpulan pemuda penolong)

## Pernikahan dengan Khadijah

- Usia 25 tahun bekerja untuk Khadijah
- Khadijah terkesan dengan kejujuran dan amanahnya
- Menikah dengan Khadijah yang berusia 40 tahun
- Khadijah adalah istri pertama dan pendukung utama
''',
      level: 'Pemula',
      durationMinutes: 25,
      orderIndex: 1,
      createdAt: DateTime.now().toIso8601String(),
    ),
    model.Material(
      id: 17,
      categoryId: 4,
      title: 'Turunnya Wahyu Pertama',
      content: '''# Turunnya Wahyu Pertama

## Periode Sebelum Kenabian

### Suka Menyendiri
- Nabi Muhammad sering bertahannuts (menyendiri) di Gua Hira
- Merenung tentang hakikat kehidupan
- Menjauhi kehidupan jahiliyah Makkah

### Mimpi yang Benar
- Bermimpi dan terwujud seperti cahaya pagi
- Merupakan bagian dari kenabian

## Peristiwa Turunnya Wahyu

### Waktu dan Tempat
- Malam 17 Ramadhan, usia 40 tahun
- Di Gua Hira, Jabal Nur

### Kedatangan Jibril
Jibril datang membawa wahyu pertama:

> "Bacalah dengan (menyebut) nama Tuhanmu yang menciptakan. Dia telah menciptakan manusia dari segumpal darah. Bacalah, dan Tuhanmu Yang Maha Pemurah, Yang mengajar (manusia) dengan perantaraan kalam. Dia mengajarkan kepada manusia apa yang tidak diketahuinya." (QS. Al-'Alaq: 1-5)

### Reaksi Nabi Muhammad
- Gemetar dan takut
- Kembali ke rumah menemui Khadijah
- Berkata: "Selimuti aku, selimuti aku!"

## Dukungan Khadijah

1. Menenangkan dan meyakinkan Nabi
2. Membawa Nabi menemui Waraqah bin Naufal
3. Waraqah mengkonfirmasi bahwa itu adalah wahyu
4. Khadijah menjadi muslim pertama

## Awal Kenabian

- Muhammad SAW resmi menjadi Nabi dan Rasul
- Dimulainya periode dakwah Islam
- 3 tahun pertama: dakwah secara sembunyi-sembunyi
- Setelahnya: dakwah terang-terangan

## Hikmah

1. Membaca adalah perintah pertama
2. Pentingnya ilmu dalam Islam
3. Dukungan keluarga sangat penting
4. Tidak ada yang perlu ditakuti kecuali Allah
''',
      level: 'Pemula',
      durationMinutes: 20,
      orderIndex: 2,
      createdAt: DateTime.now().toIso8601String(),
    ),
    model.Material(
      id: 18,
      categoryId: 4,
      title: 'Hijrah ke Madinah',
      content: '''# Hijrah ke Madinah

## Latar Belakang Hijrah

### Siksaan Kaum Quraisy
- Muslim di Makkah mengalami siksaan berat
- Berbagai cara untuk menghentikan dakwah
- Pemboikotan ekonomi dan sosial

### Bai'at Aqabah
- Penduduk Yatsrib (Madinah) menerima Islam
- Bai'at Aqabah I (12 orang)
- Bai'at Aqabah II (73 orang)
- Berjanji akan melindungi Nabi

## Proses Hijrah

### Hijrahnya Para Sahabat
- Bertahap secara diam-diam
- Menghadapi berbagai rintangan
- Sampai di Madinah dengan selamat

### Hijrahnya Rasulullah SAW

#### Persiapan
- Rencana Quraisy membunuh Nabi
- Allah perintahkan Nabi untuk hijrah
- Abu Bakar disiapkan sebagai teman perjalanan

#### Perjalanan
- Malam keberangkatan: Ali tidur di tempat tidur Nabi
- Bersama Abu Bakar menuju Gua Tsur
- Bersembunyi 3 hari di gua
- Labah-labah dan burung merpati melindungi
- Melanjutkan perjalanan dengan pemandu Abdullah bin Uraiqqith

#### Tiba di Madinah
- Disambut dengan gembira
- Unta berhenti di tanah milik dua anak yatim
- Tempat tersebut dijadikan Masjid Nabawi

## Peristiwa Penting Pasca Hijrah

### 1. Pembangunan Masjid Nabawi
Sebagai pusat kegiatan umat Islam.

### 2. Persaudaraan Muhajirin dan Anshar
Menyatukan imigran Makkah dengan penduduk Madinah.

### 3. Piagam Madinah
Konstitusi yang mengatur kehidupan bermasyarakat.

## Makna Hijrah

1. Perpindahan dari tempat yang memusuhi ke tempat yang aman
2. Meninggalkan kemaksiatan menuju ketaatan
3. Pengorbanan demi agama Allah
4. Awal penanggalan Islam (Tahun Hijriah)

## Hikmah Hijrah

1. Pentingnya hijrah dari kemaksiatan
2. Perlunya strategi dalam berdakwah
3. Tawakal setelah berusaha maksimal
4. Persatuan umat Islam
''',
      level: 'Menengah',
      durationMinutes: 30,
      orderIndex: 3,
      createdAt: DateTime.now().toIso8601String(),
    ),
    model.Material(
      id: 19,
      categoryId: 4,
      title: 'Perang Badar',
      content: '''# Perang Badar

## Latar Belakang

### Sebab-sebab Perang
- Kafilah dagang Quraisy dari Syam dipimpin Abu Sufyan
- Kafilah membawa harta hasil rampasan dari muslim yang hijrah
- Nabi mengutus pasukan untuk menghadang kafilah

### Persiapan Quraisy
- Abu Sufyan mengirim utusan meminta bantuan
- Quraisy mengerahkan 1000 pasukan
- Muslim hanya memiliki 313 pasukan

## Jalannya Perang

### Lokasi dan Waktu
- **Tempat**: Lembah Badar
- **Tanggal**: 17 Ramadhan, 2 H (624 M)

### Persiapan Muslim
- Musyawarah tentang strategi perang
- Memindahkan posisi ke dekat sumur
- Membangun telaga untuk pasukan muslim
- Doa Nabi memohon pertolongan Allah

### Pertempuran
1. **Duel Satu Lawan Satu**
   - Hamzah vs Utbah (menang)
   - Ali vs Walid (menang)
   - Ubaidah vs Syaibah (menang)

2. **Pertempuran Massal**
   - Bantuan malaikat turun
   - Muslim berhasil mengalahkan Quraisy
   - 70 musuh terbunuh, 70 ditawan
   - 14 muslim syahid

## Tokoh-tokoh Penting

### Dari Pihak Muslim
- Nabi Muhammad SAW (komandan)
- Hamzah bin Abdul Muthalib
- Ali bin Abi Thalib
- Abu Bakar Ash-Shiddiq

### Dari Pihak Quraisy
- Abu Jahal (terbunuh)
- Utbah bin Rabi'ah (terbunuh)
- Umayyah bin Khalaf (terbunuh)

## Hasil dan Hikmah

### Hasil
- Kemenangan gemilang muslim
- Meningkatnya wibawa Islam
- Tawanan ditukar dengan tebusan atau mengajar baca tulis

### Hikmah
1. Pertolongan Allah pasti datang
2. Kesabaran dan keteguhan hati
3. Pentingnya musyawarah
4. Sedikitnya jumlah bukan penghalang kemenangan
5. Keikhlasan dalam berjihad

> "Dan sungguh Allah telah menolong kamu dalam perang Badar, padahal kamu adalah (tentara yang) lemah." (QS. Ali Imran: 123)
''',
      level: 'Menengah',
      durationMinutes: 25,
      orderIndex: 4,
      createdAt: DateTime.now().toIso8601String(),
    ),
    model.Material(
      id: 20,
      categoryId: 4,
      title: 'Fathu Makkah (Pembebasan Makkah)',
      content: '''# Fathu Makkah (Pembebasan Makkah)

## Latar Belakang

### Perjanjian Hudaibiyah
- Tahun 6 H: gencatan senjata 10 tahun
- Quraisy melanggar perjanjian dengan menyerang Bani Khuza'ah (sekutu muslim)

### Persiapan
- Nabi memutuskan untuk menaklukkan Makkah
- Persiapan dilakukan secara rahasia
- 10.000 pasukan muslim siap berangkat

## Jalannya Peristiwa

### Keberangkatan
- **Tanggal**: 10 Ramadhan, 8 H (630 M)
- Berbuka puasa di perjalanan
- Tiba di sekitar Makkah

### Strategi
1. Membagi pasukan menjadi 4 kelompok
2. Masuk Makkah dari 4 penjuru
3. Perintah: tidak boleh menumpahkan darah kecuali terpaksa

### Penaklukan
- Hampir tanpa pertempuran
- Hanya sedikit perlawanan dari Khalid bin Walid
- Penduduk Makkah menyerah
- Nabi masuk dengan menundukkan kepala

## Peristiwa Penting

### Membersihkan Ka'bah
- Menghancurkan 360 berhala di sekitar Ka'bah
- Membersihkan Ka'bah dari syirik
- Membaca ayat Al-Qur'an

### Pengampunan Umum
Nabi bertanya kepada penduduk Makkah:
> "Wahai penduduk Makkah, apa yang kalian sangka akan aku perbuat terhadap kalian?"

Mereka menjawab: "Kebaikan, engkau saudara yang mulia, anak saudara yang mulia."

Nabi bersabda:
> "Pergilah, kalian bebas!"

### Masuk Islamnya Tokoh Quraisy
- Abu Sufyan
- Hind binti Utbah
- Ikrimah bin Abu Jahal
- Banyak penduduk Makkah masuk Islam

## Setelah Fathu Makkah

### Penghancuran Berhala
- Membersihkan berhala di seluruh Makkah
- Mengutus pasukan untuk menghancurkan berhala di luar Makkah

### Stabilisasi
- Mengatur pemerintahan
- Mengajarkan Islam kepada penduduk
- Membangun fondasi masyarakat Islam

## Hikmah Fathu Makkah

1. **Kemenangan dengan Akhlak Mulia**
   - Tidak ada balas dendam
   - Pengampunan kepada musuh
   - Rendah hati dalam kemenangan

2. **Kesabaran Membuahkan Hasil**
   - 13 tahun disiksa di Makkah
   - Hijrah meninggalkan kampung halaman
   - Akhirnya kembali sebagai pemenang

3. **Pertolongan Allah**
   - Penaklukan tanpa pertumpahan darah
   - Hati musuh dilunakkan

4. **Pentingnya Strategi**
   - Persiapan matang
   - Taktik yang tepat
   - Diplomasi yang baik

## Dampak

1. Islam semakin kuat di Jazirah Arab
2. Banyak kabilah masuk Islam
3. Ka'bah kembali sebagai rumah Allah yang suci
4. Makkah menjadi pusat Islam

> "Sesungguhnya Kami telah memberikan kepadamu kemenangan yang nyata." (QS. Al-Fath: 1)
''',
      level: 'Lanjut',
      durationMinutes: 35,
      orderIndex: 5,
      createdAt: DateTime.now().toIso8601String(),
    ),

    // Additional materials for better distribution
    model.Material(
      id: 21,
      categoryId: 1,
      title: 'Tanda-tanda Orang Munafik',
      content: '''# Tanda-tanda Orang Munafik

## Pengertian Munafik

Munafik adalah orang yang menampakkan keimanan di luar, tetapi menyembunyikan kekufuran di dalam hatinya.

## Tanda-tanda Munafik

Rasulullah SAW bersabda:
> "Tanda-tanda orang munafik ada tiga: Jika berbicara ia berdusta, jika berjanji ia mengingkari, dan jika diberi amanah ia berkhianat." (HR. Bukhari dan Muslim)

### 1. Dusta dalam Perkataan
Sering berbohong dan tidak jujur dalam berbicara.

### 2. Mengingkari Janji
Tidak menepati janji yang telah dibuat.

### 3. Khianat dalam Amanah
Menyalahgunakan kepercayaan yang diberikan.

### Tanda Tambahan dari Hadits Lain:
4. Jika bertengkar ia berbuat curang
5. Jika berjanji ia ingkar
6. Malas shalat, terutama di akhir waktu
7. Tidak menyukai majelis ilmu

## Bahaya Kemunafikan

1. Ditempatkan di neraka tingkat paling bawah
2. Lebih berbahaya dari orang kafir terang-terangan
3. Merusak umat Islam dari dalam

## Cara Menghindari Kemunafikan

1. Jujur dalam perkataan dan perbuatan
2. Menepati janji
3. Menjaga amanah
4. Ikhlas dalam beribadah
5. Memperbaiki niat
6. Istiqamah dalam kebaikan
''',
      level: 'Menengah',
      durationMinutes: 18,
      orderIndex: 6,
      createdAt: DateTime.now().toIso8601String(),
    ),
    model.Material(
      id: 22,
      categoryId: 2,
      title: 'Adab Makan dan Minum',
      content: '''# Adab Makan dan Minum

## Sebelum Makan

### 1. Cuci Tangan
Membersihkan tangan sebelum makan.

### 2. Membaca Basmalah
"Bismillah" atau "Bismillahirrahmanirrahim"

### 3. Niat
Berniat makan untuk kekuatan beribadah kepada Allah.

## Saat Makan

### 1. Makan dengan Tangan Kanan
> "Apabila salah seorang dari kalian makan, hendaklah makan dengan tangan kanannya." (HR. Muslim)

### 2. Makan dari yang Terdekat
Tidak mengambil makanan yang jauh dari hadapan kita.

### 3. Tidak Mencela Makanan
> "Nabi tidak pernah mencela makanan. Jika beliau menyukainya, beliau makan. Jika tidak, beliau tinggalkan." (HR. Bukhari)

### 4. Tidak Berlebihan
Makan secukupnya, tidak berlebih-lebihan.

### 5. Duduk dengan Sopan
Tidak bersandar atau berbaring saat makan.

## Setelah Makan

### 1. Membaca Hamdalah
"Alhamdulillahi  alladzi ath'amana wa saqana wa ja'alana minal muslimin"

### 2. Membersihkan Mulut
Berkumur setelah makan.

### 3. Mencuci Tangan
Membersihkan tangan dari sisa makanan.

## Adab Minum

### 1. Duduk Saat Minum
Dianjurkan duduk, tidak berdiri.

### 2. Membaca Basmalah
Sebelum minum, membaca bismillah.

### 3. Minum dengan 3 Tegukan
Tidak minum langsung habis dalam satu tegukan.

### 4. Tidak Meniup Minuman
Menunggu dingin, tidak meniup.

### 5. Mengucap Hamdalah
Setelah selesai minum.

## Larangan

1. Makan dan minum sambil berdiri (makruh)
2. Makan dengan tangan kiri
3. Makan terlalu kenyang
4. Bernapas dalam gelas
5. Meniup makanan/minuman panas
''',
      level: 'Pemula',
      durationMinutes: 15,
      orderIndex: 6,
      createdAt: DateTime.now().toIso8601String(),
    ),
    model.Material(
      id: 23,
      categoryId: 3,
      title: 'Silaturahmi',
      content: '''# Silaturahmi

## Pengertian

Silaturahmi adalah menyambung tali persaudaraan dengan kerabat dan sesama muslim.

## Keutamaan Silaturahmi

### 1. Memperpanjang Umur dan Melapangkan Rezeki
> "Barangsiapa ingin dilapangkan rezekinya dan dipanjangkan umurnya, maka hendaklah ia menyambung silaturahmi." (HR. Bukhari)

### 2. Termasuk Iman kepada Allah
> "Barangsiapa yang beriman kepada Allah dan Hari Akhir, hendaklah ia menyambung silaturahmi." (HR. Bukhari)

### 3. Dimuliakan oleh Allah
Orang yang menyambung silaturahmi akan mendapat kecintaan Allah.

### 4. Dosa-dosa Diampuni
Silaturahmi menghapus dosa dan kesalahan.

## Cara Melakukan Silaturahmi

1. **Mengunjungi Kerabat**
   Berkunjung ke rumah saudara dan kerabat.

2. **Memberi Hadiah**
   > "Saling memberi hadiahlah, maka kalian akan saling mencintai." (HR. Bukhari)

3. **Menelepon atau Berkirim Kabar**
   Di zaman modern, bisa melalui telepon atau media sosial.

4. **Membantu yang Membutuhkan**
   Meringankan beban saudara yang kesulitan.

5. **Mendoakan**
   Selalu mendoakan kebaikan untuk saudara.

## Memutuskan Silaturahmi

### Bahaya Memutus Silaturahmi:
1. Tidak akan masuk surga
2. Doa tidak dikabulkan
3. Rezeki disempitkan
4. Mendapat laknat Allah

> "Tidak akan masuk surga orang yang memutuskan silaturahmi." (HR. Bukhari dan Muslim)

## Adab Silaturahmi

1. Memilih waktu yang tepat
2. Tidak memberatkan yang dikunjungi
3. Membawa oleh-oleh (jika mampu)
4. Tidak lama-lama bertamu
5. Berbicara yang baik-baik
6. Tidak membicarakan aib orang lain

## Hikmah Silaturahmi

1. Mempererat tali persaudaraan
2. Menciptakan keharmonisan keluarga
3. Saling tolong-menolong
4. Mendapat keberkahan hidup
5. Menjaga dari perpecahan
''',
      level: 'Pemula',
      durationMinutes: 20,
      orderIndex: 6,
      createdAt: DateTime.now().toIso8601String(),
    ),
    model.Material(
      id: 24,
      categoryId: 4,
      title: 'Isra Mi\'raj',
      content: '''# Isra Mi'raj

## Pengertian

- **Isra**: Perjalanan malam Nabi Muhammad SAW dari Masjidil Haram (Makkah) ke Masjidil Aqsa (Palestina)
- **Mi'raj**: Perjalanan naik ke langit hingga Sidratul Muntaha

## Waktu Peristiwa

- Tahun ke-10 kenabian (sebelum Hijrah)
- Malam 27 Rajab (menurut pendapat yang masyhur)
- Masa yang berat bagi Nabi: wafatnya Khadijah dan Abu Thalib

## Perjalanan Isra

### Dari Makkah ke Palestina

1. **Kendaraan Buraq**
   - Kendaraan yang lebih cepat dari kilat
   - Setiap langkah sejauh pandangan mata

2. **Rute Perjalanan**
   - Melewati Madinah
   - Melewati Sinai (tempat Nabi Musa)
   - Melewati Bethlehem (tempat Nabi Isa lahir)
   - Tiba di Masjidil Aqsa

3. **Shalat Bersama Para Nabi**
   - Nabi menjadi imam shalat
   - Diikuti oleh para nabi dan rasul terdahulu

## Perjalanan Mi'raj

### Naik ke Langit

#### Langit Pertama
Bertemu Nabi Adam AS (Bapak manusia)

#### Langit Kedua
Bertemu Nabi Isa AS dan Nabi Yahya AS

#### Langit Ketiga
Bertemu Nabi Yusuf AS (diberi separuh kecantikan)

#### Langit Keempat
Bertemu Nabi Idris AS

#### Langit Kelima
Bertemu Nabi Harun AS

#### Langit Keenam
Bertemu Nabi Musa AS

#### Langit Ketujuh
Bertemu Nabi Ibrahim AS (mirip dengan Nabi Muhammad)

### Sidratul Muntaha
- Pohon bidara di ujung langit ketujuh
- Tempat berakhirnya ilmu makhluk

### Diperintahkan Shalat 50 Waktu
- Allah mewajibkan shalat 50 waktu
- Nabi Musa menyarankan untuk meminta keringanan
- Berkali-kali minta dikurangi
- Akhirnya menjadi 5 waktu dengan pahala 50 waktu

## Diperlihatkan Surga dan Neraka

- Melihat nikmat ahli surga
- Melihat siksa ahli neraka
- Berbagai jenis siksa untuk berbagai dosa

## Reaksi Kaum Quraisy

### Mendustakan
Kebanyakan orang Quraisy mendustakan peristiwa ini.

### Ujian bagi Kaum Muslim
- Beberapa muslim yang lemah iman murtad
- Abu Bakar Ash-Shiddiq membenarkan dengan yakin
- Mendapat gelar "Ash-Shiddiq" (yang membenarkan)

### Bukti Kebenaran
- Nabi menjelaskan ciri-ciri Masjidil Aqsa
- Menceritakan kafilah yang akan datang
- Semua terbukti benar

## Hikmah Isra Mi'raj

1. **Keagungan Allah**
   Menunjukkan kekuasaan Allah yang tidak terbatas.

2. **Kemuliaan Nabi Muhammad**
   Nabi diangkat derajatnya melebihi nabi-nabi lain.

3. **Pentingnya Shalat**
   Satu-satunya ibadah yang diperintahkan di langit.

4. **Penghiburan**
   Di masa sulit, Allah menghibur Nabi dengan perjalanan agung.

5. **Ujian Keimanan**
   Memisahkan yang beriman kuat dan yang lemah.

> "Maha Suci Allah, yang telah memperjalankan hamba-Nya pada suatu malam dari Masjidil Haram ke Masjidil Aqsa yang telah Kami berkahi sekelilingnya..." (QS. Al-Isra: 1)
''',
      level: 'Lanjut',
      durationMinutes: 30,
      orderIndex: 6,
      createdAt: DateTime.now().toIso8601String(),
    ),
  ];
}
