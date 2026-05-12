# Identitas
Rafi Hadianto Aribowo
242410102006
PBM (B)

# Struktur Folder
lib/
├── configs/
│   └── config.dart           # Konfigurasi BASE URL & Endpoint API
├── models/
│   ├── produk_model.dart     # Mapping JSON untuk data Produk
│   └── user_model.dart       # Mapping JSON untuk data User & Token
├── providers/
│   ├── auth_provider.dart    # State management untuk Login & Logout
│   ├── manajemen_produk_provider.dart # Logic untuk Simpan Produk
│   ├── produk_provider.dart  # State management untuk List Produk
│   └── submit_produk_provider.dart    # Logic untuk Submit Tugas
├── screens/
│   ├── home_page.dart        # UI Halaman Utama (Katalog)
│   ├── login_page.dart       # UI Halaman Login
│   ├── manajemen_page.dart   # UI Halaman Tambah/Simpan Produk
│   └── submit_produk_page.dart # UI Halaman Pengumpulan Tugas
├── services/
│   ├── auth_service.dart     # Service API untuk Autentikasi
│   └── produk_service.dart   # Service API untuk Produk & Submit
├── utils/
│   ├── color.dart            # Definisi palet warna aplikasi
│   ├── font.dart             # Konfigurasi Google Fonts (Poppins)
│   └── routes.dart           # Pengaturan navigasi (Named Routes)
├── widgets/
│   ├── kartu_produk.dart     # Custom Widget Kartu (Shadow & Stroke)
│   ├── kolom_teks.dart       # Custom Widget Input Field
│   └── tombol.dart           # Custom Widget Button (Loading state)
└── main.dart                 # Entry point & Provider initialization

# Screenshort
| Login Page | Home Page | Katalog Produk |
| :---: | :---: | :---: |
| ![Login](login_page.png) | ![Home](home_page.png) | ![Katalog](lihatProduk_page.png) |

| Simpan Produk | Submit Tugas |
| :---: | :---: |
| ![Simpan](simpanProduk_page.png) | ![Submit](submit_page.png) |
