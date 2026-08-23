# GameTopUp - Aplikasi Top Up Game Sederhana (PBO Dart)

Aplikasi konsol interaktif berbasis bahasa pemrograman **Dart** yang dirancang khusus untuk memenuhi tugas mata kuliah **Pemrograman Berorientasi Objek (PBO / OOP)**.

Aplikasi ini dapat dijalankan langsung di terminal lokal maupun di **[DartPad](https://dartpad.dev)** (versi *single file*).

---

## 📋 Daftar Fitur Aplikasi
1. **Menu Utama Interaktif**: Menampilkan pilihan game populer dan opsi keluar program.
2. **Katalog 5 Game Populer**:
   - Mobile Legends
   - Free Fire
   - PUBG Mobile
   - Valorant
   - Genshin Impact
3. **Input Data Pemain**: Meminta input User ID dengan validasi tidak boleh kosong.
4. **Pilihan Nominal / Paket**: Menampilkan daftar nominal beserta harga spesifik setiap game.
5. **Pilihan Metode Pembayaran (Polimorfik)**:
   - Dana
   - OVO
   - GoPay
   - Transfer Bank (Virtual Account)
6. **Perhitungan Total Pembayaran**: Menghitung harga asli dan biaya administrasi (jika ada).
7. **Nomor Transaksi Otomatis**: Format auto-increment seperti `TRX-001`, `TRX-002`, dst.
8. **Struk Rincian Transaksi**: Menampilkan struk lengkap dengan status **BERHASIL**.
9. **Perulangan Transaksi**: Menanyakan apakah ingin bertransaksi kembali atau keluar.
10. **Validasi Input**: Menjaga agar aplikasi tidak *crash* jika user salah memasukkan nomor/angka.

---

## 🏛️ Konsep PBO yang Diterapkan

| No | Konsep PBO | Letak Penerapan dalam Kode | Penjelasan |
|---|---|---|---|
| 1 | **Class** | `class Game`, `class User`, `class Transaction`, `class NominalTopUp`, `class TopUpService`, `abstract class PaymentMethod` | Blueprint / cetak biru untuk menciptakan objek dengan atribut dan perilakunya masing-masing. |
| 2 | **Object** | `TopUpService app = TopUpService();`<br>`User user = User(userId: userId);`<br>`Transaction transaksi = Transaction(...);` | Instansiasi konkret dari class yang memiliki state (nilai atribut) dan dapat mengeksekusi method. |
| 3 | **Attribute / Property** | `final String nama;`<br>`final double harga;`<br>`String _userId;` | Variabel yang melekat di dalam class untuk menyimpan karakteristik atau data objek. |
| 4 | **Constructor** | `NominalTopUp({required this.namaPaket, ...})`<br>`DanaPayment() : super(...)`<br>`Transaction({...}) : waktuTransaksi = DateTime.now();` | Method khusus untuk menginisialisasi nilai atribut saat objek pertama kali diciptakan. |
| 5 | **Encapsulation (Enkapsulasi)** | `String _userId;`<br>`String _username;`<br>`int _counterTransaksi;` | Menyembunyikan atribut penting menggunakan awalan garis bawah (`_`) agar tidak bisa dimodifikasi sembarangan dari luar class. |
| 6 | **Getter & Setter** | `String get userId => _userId;`<br>`set userId(String value) { ... }` | Mengontrol hak akses baca (`get`) dan tulis (`set`) pada variabel privat dengan proteksi validasi. |
| 7 | **Inheritance (Pewarisan)** | `class DanaPayment extends PaymentMethod`<br>`class OvoPayment extends PaymentMethod`<br>`class GopayPayment extends PaymentMethod`<br>`class BankTransferPayment extends PaymentMethod` | Subclass mewarisi seluruh atribut dan method dari superclass `PaymentMethod` menggunakan kata kunci `extends`. |
| 8 | **Polymorphism (Polimorfisme)** | `@override double hitungTotalBayar(...)`<br>`@override void prosesPembayaran(...)` | Kemampuan objek berbeda untuk merespons method yang sama dengan perilaku spesifik masing-masing melalui *method overriding* (`@override`). |
| 9 | **Abstraction (Abstraksi)** | `abstract class PaymentMethod` | Menyembunyikan detail teknis dan menyediakan kontrak antarmuka dasar yang wajib diimplementasikan oleh class turunannya. |
| 10 | **Tipe Data Primitive & Complex** | `String`, `int`, `double`, `bool`, `DateTime` | Penggunaan tipe data bawaan Dart sesuai kebutuhan representasi data. |
| 11 | **List** | `final List<Game> daftarGame = [];`<br>`final List<NominalTopUp> daftarNominal;` | Koleksi data terurut untuk menampung daftar game, nominal harga, dan metode pembayaran. |
| 12 | **Enum** | `enum StatusTransaksi { BERHASIL, GAGAL, PENDING }` | Tipe data enumerasi khusus untuk mendefinisikan status transaksi yang konsisten dan terhindar dari *typo*. |
| 13 | **Conditional Statement** | `if-else`, `switch-case`, `tryParse` | Logika percabangan untuk memvalidasi input user dan menentukan alur eksekusi program. |
| 14 | **Looping** | `while (sedangBerjalan)`, `for (int i = 0; i < ...)` | Perulangan untuk navigasi menu utama dan pencetakan daftar data katalog. |

---

## 📂 Struktur Program

### 1. Struktur Multi-File (Modular)
```text
lib/
├── main.dart                      # Entry point utama aplikasi modular
├── models/
│   ├── game.dart                  # Model Game
│   ├── nominal.dart               # Model Nominal Top Up
│   ├── user.dart                  # Model User dengan enkapsulasi
│   └── transaction.dart           # Model Transaksi & Enum Status
├── payment/
│   ├── payment_method.dart        # Abstract class PaymentMethod
│   ├── dana_payment.dart          # Subclass pembayaran Dana
│   ├── gopay_payment.dart         # Subclass pembayaran GoPay
│   ├── ovo_payment.dart           # Subclass pembayaran OVO
│   └── bank_payment.dart          # Subclass pembayaran Bank Transfer
└── services/
    └── topup_service.dart         # Pengelola alur aplikasi & transaksi
```

### 2. Struktur Single-File (Siap untuk DartPad)
- [`bin/main.dart`](file:///c:/Users/ASUS/uas%20pbo/bin/main.dart) atau [`main.dart`](file:///c:/Users/ASUS/uas%20pbo/main.dart) : Seluruh kode digabungkan dalam satu file lengkap dengan komentar penjelasan, siap di-*copy-paste* ke DartPad.

---

## 🚀 Cara Menjalankan Program

### Cara 1: Menjalankan di Terminal Lokal
1. Buka terminal di folder proyek `c:\Users\ASUS\uas pbo`.
2. Jalankan perintah:
   ```bash
   dart run bin/main.dart
   ```
   *atau*
   ```bash
   dart run lib/main.dart
   ```

### Cara 2: Menjalankan di DartPad (Browser)
1. Buka browser dan kunjungi **[https://dartpad.dev](https://dartpad.dev)**.
2. Salin (*copy*) seluruh isi file [`main.dart`](file:///c:/Users/ASUS/uas%20pbo/main.dart) atau [`bin/main.dart`](file:///c:/Users/ASUS/uas%20pbo/bin/main.dart).
3. Tempel (*paste*) ke editor DartPad.
4. Klik tombol **Run** di pojok kanan atas DartPad.
5. Masukkan input interaktif di panel konsol DartPad.
