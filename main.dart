// =============================================================================
//                             ALADIN STORE
//               APLIKASI TOP UP GAME RESMI & TERPERCAYA (DART)
//       DIBUAT UNTUK MEMENUHI TUGAS PEMROGRAMAN BERORIENTASI OBJEK (PBO)
// =============================================================================
// File ini dirancang sebagai SINGLE FILE sehingga dapat dijalankan 100% langsung
// di terminal lokal maupun di DARTPAD (https://dartpad.dev).
//
// Seluruh konsep PBO telah ditandai dengan komentar khusus:
// // CLASS, // OBJECT, // CONSTRUCTOR, // ATTRIBUTE, // VARIABLE, // METHOD,
// // ENCAPSULATION, // INHERITANCE, // POLYMORPHISM, // ABSTRACTION,
// // GETTER, // SETTER, // TIPE DATA, // LIST, // ENUM, dll.
// =============================================================================

import 'dart:io';

// =============================================================================
// 1. ENUM (TIPE DATA ENUMERASI)
// Penjelasan: Enum digunakan untuk mendefinisikan sekumpulan nilai konstan yang tetap.
// =============================================================================
// ENUM
// TIPE DATA: Enum StatusTransaksi
enum StatusTransaksi {
  BERHASIL,
  GAGAL,
  PENDING
}

// =============================================================================
// 2. CLASS NOMINAL TOP UP (MODEL DATA PILIHAN NOMINAL)
// =============================================================================
// CLASS
// Class digunakan sebagai blueprint / cetak biru untuk membuat object.
class NominalTopUp {
  // ATTRIBUTE / PROPERTY
  // TIPE DATA: String (teks) dan double (bilangan desimal / nominal uang)
  final String namaPaket;
  final double harga;

  // CONSTRUCTOR
  // Constructor adalah method khusus yang otomatis dipanggil saat objek dibuat.
  NominalTopUp({
    required this.namaPaket,
    required this.harga,
  });

  // METHOD
  // Method untuk menampilkan format informasi paket nominal
  String formatNominal() {
    return '$namaPaket - Rp${harga.toInt()}';
  }
}

// =============================================================================
// 3. CLASS GAME (MODEL DATA GAME & DAFTAR ITEM TOP UP)
// =============================================================================
// CLASS
class Game {
  // ATTRIBUTE / PROPERTY
  // TIPE DATA: String dan List (koleksi data terurut)
  // LIST
  final String nama;
  final List<NominalTopUp> daftarNominal;

  // CONSTRUCTOR
  // Parameterized constructor untuk inisialisasi nama game dan daftar nominalnya
  Game({
    required this.nama,
    required this.daftarNominal,
  });

  // METHOD
  // Method untuk menampilkan daftar nominal yang tersedia pada game ini
  void tampilkanDaftarNominal() {
    print('\nPilih nominal:');
    // LOOPING (for loop)
    for (int i = 0; i < daftarNominal.length; i++) {
      print('${i + 1}. ${daftarNominal[i].formatNominal()}');
    }
  }
}

// =============================================================================
// 4. CLASS USER & ENKAPSULASI (ENCAPSULATION)
// Penjelasan:
// - Atribut dibuat privat menggunakan tanda garis bawah (_) agar tidak bisa
//   diubah secara sembarangan dari luar class.
// - Akses baca dan tulis dikontrol melalui Getter dan Setter dengan validasi.
// =============================================================================
// CLASS
class User {
  // ATTRIBUTE / PROPERTY
  // ENCAPSULATION
  // Variabel privat ditandai dengan awalan underscore (_)
  // TIPE DATA: String
  String _userId;
  String _username;

  // CONSTRUCTOR
  User({required String userId, String username = 'Pemain'})
      : _userId = userId,
        _username = username;

  // GETTER
  // Getter digunakan untuk membaca nilai dari atribut privat _userId
  String get userId => _userId;

  // GETTER
  // Getter untuk membaca nilai dari atribut privat _username
  String get username => _username;

  // SETTER
  // Setter digunakan untuk mengubah nilai atribut privat dengan proteksi/validasi
  set userId(String value) {
    if (value.trim().isNotEmpty) {
      _userId = value.trim();
    } else {
      print('Peringatan: User ID tidak boleh kosong!');
    }
  }

  // SETTER
  set username(String value) {
    if (value.trim().isNotEmpty) {
      _username = value.trim();
    }
  }

  // METHOD
  void tampilkanInfoUser() {
    print('User ID: $_userId | Username: $_username');
  }
}

// =============================================================================
// 5. ABSTRACTION (ABSTRACT CLASS METODE PEMBAYARAN)
// Penjelasan:
// - Abstract class PaymentMethod bertindak sebagai kontrak / interface.
// - Tidak dapat diinstansiasi langsung, wajib diturunkan dan diimplementasikan
//   oleh subclass metode pembayaran konkret.
// =============================================================================
// ABSTRACTION
// CLASS
abstract class PaymentMethod {
  // ATTRIBUTE
  // TIPE DATA: String
  final String namaMetode;
  final double biayaAdmin;

  // CONSTRUCTOR
  PaymentMethod({
    required this.namaMetode,
    this.biayaAdmin = 0.0,
  });

  // METHOD (Abstract Method tanpa bodi)
  // Wajib di-override oleh class turunan
  double hitungTotalBayar(double hargaAsli);

  // METHOD (Abstract Method)
  void prosesPembayaran(double total);
}

// =============================================================================
// 6. INHERITANCE (PEWARISAN) & POLYMORPHISM (POLIMORFISME)
// Penjelasan:
// - Class DanaPayment, GopayPayment, OvoPayment, dan BankTransferPayment
//   mewarisi (extends) sifat dari parent class PaymentMethod.
// - Masing-masing class turunan menimpa (@override) method hitungTotalBayar
//   dan prosesPembayaran sesuai karakteristiknya (Polimorfisme).
// =============================================================================

// INHERITANCE
// CLASS
class DanaPayment extends PaymentMethod {
  // CONSTRUCTOR
  // Memanggil constructor dari superclass (PaymentMethod)
  DanaPayment() : super(namaMetode: 'Dana', biayaAdmin: 0.0);

  // POLYMORPHISM
  // Method overriding: Mengubah implementasi method dari superclass
  @override
  double hitungTotalBayar(double hargaAsli) {
    // Dana bebas biaya admin (Rp0)
    return hargaAsli + biayaAdmin;
  }

  // POLYMORPHISM
  @override
  void prosesPembayaran(double total) {
    print('Memproses pembayaran via Saldo DANA...');
  }
}

// INHERITANCE
// CLASS
class OvoPayment extends PaymentMethod {
  // CONSTRUCTOR
  OvoPayment() : super(namaMetode: 'OVO', biayaAdmin: 0.0);

  // POLYMORPHISM
  @override
  double hitungTotalBayar(double hargaAsli) {
    return hargaAsli + biayaAdmin;
  }

  // POLYMORPHISM
  @override
  void prosesPembayaran(double total) {
    print('Memproses pembayaran via Dompet OVO...');
  }
}

// INHERITANCE
// CLASS
class GopayPayment extends PaymentMethod {
  // CONSTRUCTOR
  GopayPayment() : super(namaMetode: 'GoPay', biayaAdmin: 0.0);

  // POLYMORPHISM
  @override
  double hitungTotalBayar(double hargaAsli) {
    return hargaAsli + biayaAdmin;
  }

  // POLYMORPHISM
  @override
  void prosesPembayaran(double total) {
    print('Memproses pembayaran via GoPay Instant...');
  }
}

// INHERITANCE
// CLASS
class BankTransferPayment extends PaymentMethod {
  // CONSTRUCTOR
  // Transfer bank memiliki biaya administrasi sistem Rp1.000
  BankTransferPayment()
      : super(namaMetode: 'Transfer Bank (Virtual Account)', biayaAdmin: 1000.0);

  // POLYMORPHISM
  @override
  double hitungTotalBayar(double hargaAsli) {
    return hargaAsli + biayaAdmin;
  }

  // POLYMORPHISM
  @override
  void prosesPembayaran(double total) {
    print('Membuat kode Virtual Account (VA) Transfer Bank...');
  }
}

// =============================================================================
// 7. CLASS TRANSACTION (MODEL DATA TRANSAKSI LENGKAP)
// =============================================================================
// CLASS
class Transaction {
  // ATTRIBUTE / PROPERTY
  // TIPE DATA: String, Game (Object), User (Object), NominalTopUp (Object), PaymentMethod (Object), Enum
  final String noTransaksi;
  final Game game;
  final User user;
  final NominalTopUp nominal;
  final PaymentMethod paymentMethod;
  final StatusTransaksi status;
  final DateTime waktuTransaksi;

  // CONSTRUCTOR
  Transaction({
    required this.noTransaksi,
    required this.game,
    required this.user,
    required this.nominal,
    required this.paymentMethod,
    this.status = StatusTransaksi.BERHASIL,
  }) : waktuTransaksi = DateTime.now();

  // METHOD
  // Method untuk menampilkan struk / rincian detail transaksi sesuai format
  void tampilkanDetailTransaksi() {
    print('\n====================================');
    print('          ALADIN STORE              ');
    print('        DETAIL TRANSAKSI            ');
    print('====================================');
    print('No. Transaksi : $noTransaksi');
    print('Game          : ${game.nama}');
    print('User ID       : ${user.userId}');
    print('Nominal       : ${nominal.namaPaket}');
    print('Harga         : Rp${nominal.harga.toInt()}');
    if (paymentMethod.biayaAdmin > 0) {
      print('Biaya Admin   : Rp${paymentMethod.biayaAdmin.toInt()}');
      print('Total Bayar   : Rp${paymentMethod.hitungTotalBayar(nominal.harga).toInt()}');
    }
    print('Pembayaran    : ${paymentMethod.namaMetode}');
    print('Status        : ${status.name}');
    print('====================================');
    print('Terima kasih telah menggunakan Aladin Store!\n');
  }
}

// =============================================================================
// 8. CLASS TOPUP SERVICE (PENGELOLA APLIKASI & LOGIKA SISTEM)
// =============================================================================
// CLASS
class TopUpService {
  // ATTRIBUTE / PROPERTY
  // LIST
  // Koleksi data game dan metode pembayaran yang tersedia di sistem
  final List<Game> daftarGame = [];
  final List<PaymentMethod> daftarPembayaran = [];
  
  // VARIABLE
  // TIPE DATA: int untuk counter otomatis nomor transaksi
  int _counterTransaksi = 1;

  // CONSTRUCTOR
  TopUpService() {
    _inisialisasiData();
  }

  // METHOD PRIVAT
  // Inisialisasi data katalog game dan pilihan nominal top up
  void _inisialisasiData() {
    // OBJECT: Membuat objek-objek Game beserta nominalnya
    daftarGame.add(Game(
      nama: 'Mobile Legends',
      daftarNominal: [
        NominalTopUp(namaPaket: '86 Diamonds', harga: 20000),
        NominalTopUp(namaPaket: '172 Diamonds', harga: 40000),
        NominalTopUp(namaPaket: '257 Diamonds', harga: 60000),
        NominalTopUp(namaPaket: '706 Diamonds', harga: 150000),
      ],
    ));

    daftarGame.add(Game(
      nama: 'Free Fire',
      daftarNominal: [
        NominalTopUp(namaPaket: '100 Diamonds', harga: 15000),
        NominalTopUp(namaPaket: '310 Diamonds', harga: 45000),
        NominalTopUp(namaPaket: '520 Diamonds', harga: 75000),
      ],
    ));

    daftarGame.add(Game(
      nama: 'PUBG Mobile',
      daftarNominal: [
        NominalTopUp(namaPaket: '60 UC', harga: 15000),
        NominalTopUp(namaPaket: '325 UC', harga: 75000),
        NominalTopUp(namaPaket: '660 UC', harga: 150000),
      ],
    ));

    daftarGame.add(Game(
      nama: 'Valorant',
      daftarNominal: [
        NominalTopUp(namaPaket: '475 Points', harga: 50000),
        NominalTopUp(namaPaket: '1000 Points', harga: 100000),
        NominalTopUp(namaPaket: '2050 Points', harga: 200000),
      ],
    ));

    daftarGame.add(Game(
      nama: 'Genshin Impact',
      daftarNominal: [
        NominalTopUp(namaPaket: '60 Genesis Crystals', harga: 16000),
        NominalTopUp(namaPaket: '300+30 Genesis Crystals', harga: 79000),
        NominalTopUp(namaPaket: '980+110 Genesis Crystals', harga: 250000),
        NominalTopUp(namaPaket: 'Blessing of the Welkin Moon', harga: 79000),
      ],
    ));

    // OBJECT: Membuat objek metode pembayaran konkret (Inheritance & Polymorphism)
    daftarPembayaran.add(DanaPayment());
    daftarPembayaran.add(OvoPayment());
    daftarPembayaran.add(GopayPayment());
    daftarPembayaran.add(BankTransferPayment());
  }

  // METHOD
  // Method untuk menampilkan header menu utama
  void tampilkanHeader() {
    print('====================================');
    print('            ALADIN STORE            ');
    print('       TOP UP GAME OFFICIAL         ');
    print('====================================\n');
  }

  // METHOD
  // Method untuk menampilkan daftar game yang tersedia
  void tampilkanMenuGame() {
    // LOOPING
    for (int i = 0; i < daftarGame.length; i++) {
      print('${i + 1}. ${daftarGame[i].nama}');
    }
    print('0. Keluar\n');
  }

  // METHOD
  // Method untuk menampilkan daftar metode pembayaran yang tersedia
  void tampilkanMetodePembayaran() {
    print('\nPilih metode pembayaran:');
    for (int i = 0; i < daftarPembayaran.length; i++) {
      print('${i + 1}. ${daftarPembayaran[i].namaMetode}');
    }
  }

  // METHOD
  // Method utama untuk menjalankan alur transaksi top up
  void jalankanAplikasi() {
    // VARIABLE
    // TIPE DATA: bool (boolean) untuk mengontrol perulangan program
    bool sedangBerjalan = true;

    // LOOPING (while loop)
    while (sedangBerjalan) {
      tampilkanHeader();
      tampilkanMenuGame();

      // INPUT / OUTPUT
      stdout.write('Pilih game: ');
      // TIPE DATA: String? (nullable String)
      String? inputPilihanGame = stdin.readLineSync()?.trim();

      // VALIDASI INPUT & CONDITIONAL STATEMENT (if-else)
      if (inputPilihanGame == '0') {
        print('\nTerima kasih telah menggunakan Aladin Store. Sampai jumpa!');
        sedangBerjalan = false;
        break;
      }

      int? indexGame = int.tryParse(inputPilihanGame ?? '');
      if (indexGame == null || indexGame < 1 || indexGame > daftarGame.length) {
        print('\n[!] Pilihan game tidak valid. Silakan coba lagi.\n');
        continue;
      }

      // OBJECT: Mengambil objek Game yang dipilih
      Game gameTerpilih = daftarGame[indexGame - 1];

      // Input User ID
      String userId = '';
      while (userId.isEmpty) {
        stdout.write('\nMasukkan User ID: ');
        userId = stdin.readLineSync()?.trim() ?? '';
        if (userId.isEmpty) {
          print('[!] User ID tidak boleh kosong.');
        }
      }

      // OBJECT: Membuat objek User dengan encapsulation
      User user = User(userId: userId);

      // Menampilkan daftar nominal game yang dipilih
      gameTerpilih.tampilkanDaftarNominal();

      // Memilih nominal top up dengan validasi
      NominalTopUp? nominalTerpilih;
      while (nominalTerpilih == null) {
        stdout.write('\nPilih nominal: ');
        String? inputNominal = stdin.readLineSync()?.trim();
        int? indexNominal = int.tryParse(inputNominal ?? '');

        if (indexNominal != null && indexNominal >= 1 && indexNominal <= gameTerpilih.daftarNominal.length) {
          nominalTerpilih = gameTerpilih.daftarNominal[indexNominal - 1];
        } else {
          print('[!] Pilihan nominal tidak valid. Silakan pilih nomor yang tersedia.');
        }
      }

      // Menampilkan dan memilih metode pembayaran
      tampilkanMetodePembayaran();
      PaymentMethod? pembayaranTerpilih;
      while (pembayaranTerpilih == null) {
        stdout.write('\nPilih pembayaran: ');
        String? inputBayar = stdin.readLineSync()?.trim();
        int? indexBayar = int.tryParse(inputBayar ?? '');

        if (indexBayar != null && indexBayar >= 1 && indexBayar <= daftarPembayaran.length) {
          pembayaranTerpilih = daftarPembayaran[indexBayar - 1];
        } else {
          print('[!] Pilihan metode pembayaran tidak valid.');
        }
      }

      // POLYMORPHISM: Memanggil method prosesPembayaran pada objek PaymentMethod konkret
      pembayaranTerpilih.prosesPembayaran(nominalTerpilih.harga);

      // Membuat nomor transaksi otomatis (Format: ALADIN-TRX-001, ALADIN-TRX-002, dst.)
      String noTrx = 'ALADIN-TRX-${_counterTransaksi.toString().padLeft(3, '0')}';
      _counterTransaksi++;

      // OBJECT: Membuat objek Transaksi
      Transaction transaksi = Transaction(
        noTransaksi: noTrx,
        game: gameTerpilih,
        user: user,
        nominal: nominalTerpilih,
        paymentMethod: pembayaranTerpilih,
        status: StatusTransaksi.BERHASIL,
      );

      // Menampilkan struk transaksi
      transaksi.tampilkanDetailTransaksi();

      // Menu untuk transaksi kembali atau keluar
      stdout.write('Apakah ingin melakukan transaksi lagi? (y/t): ');
      String? konfirmasi = stdin.readLineSync()?.trim().toLowerCase();
      if (konfirmasi != 'y' && konfirmasi != 'ya') {
        print('\nTerima kasih telah berbelanja di Aladin Store! Program selesai.');
        sedangBerjalan = false;
      } else {
        print('\n------------------------------------\n');
      }
    }
  }
}

// =============================================================================
// 9. FUNGSI UTAMA (MAIN FUNCTION)
// Penjelasan: Titik awal mula (entry point) dari setiap program Dart.
// =============================================================================
void main() {
  // OBJECT: Instansiasi objek TopUpService
  TopUpService app = TopUpService();

  // METHOD: Memanggil method jalankanAplikasi
  app.jalankanAplikasi();
}
