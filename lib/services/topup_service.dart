// =============================================================================
// SERVICE: TOPUP SERVICE (PENGELOLA APLIKASI & ALUR BISNIS)
// =============================================================================

import 'dart:io';
import '../models/game.dart';
import '../models/nominal.dart';
import '../models/user.dart';
import '../models/transaction.dart';
import '../payment/payment_method.dart';
import '../payment/dana_payment.dart';
import '../payment/ovo_payment.dart';
import '../payment/gopay_payment.dart';
import '../payment/bank_payment.dart';

// CLASS
class TopUpService {
  // ATTRIBUTE / PROPERTY
  // LIST
  final List<Game> daftarGame = [];
  final List<PaymentMethod> daftarPembayaran = [];
  
  // VARIABLE
  // TIPE DATA: int
  int _counterTransaksi = 1;

  // CONSTRUCTOR
  TopUpService() {
    _inisialisasiData();
  }

  // METHOD PRIVAT
  void _inisialisasiData() {
    // OBJECT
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

    // OBJECT (Polymorphic Payment Methods)
    daftarPembayaran.add(DanaPayment());
    daftarPembayaran.add(OvoPayment());
    daftarPembayaran.add(GopayPayment());
    daftarPembayaran.add(BankTransferPayment());
  }

  // METHOD
  void tampilkanHeader() {
    print('====================================');
    print('             GAMETOPUP              ');
    print('          TOP UP GAME APP           ');
    print('====================================\n');
  }

  // METHOD
  void tampilkanMenuGame() {
    // LOOPING
    for (int i = 0; i < daftarGame.length; i++) {
      print('${i + 1}. ${daftarGame[i].nama}');
    }
    print('0. Keluar\n');
  }

  // METHOD
  void tampilkanMetodePembayaran() {
    print('\nPilih metode pembayaran:');
    for (int i = 0; i < daftarPembayaran.length; i++) {
      print('${i + 1}. ${daftarPembayaran[i].namaMetode}');
    }
  }

  // METHOD
  void jalankanAplikasi() {
    // VARIABLE
    // TIPE DATA: bool
    bool sedangBerjalan = true;

    // LOOPING (while loop)
    while (sedangBerjalan) {
      tampilkanHeader();
      tampilkanMenuGame();

      // INPUT / OUTPUT
      stdout.write('Pilih game: ');
      String? inputPilihanGame = stdin.readLineSync()?.trim();

      // CONDITIONAL STATEMENT
      if (inputPilihanGame == '0') {
        print('\nTerima kasih telah menggunakan GameTopUp. Sampai jumpa!');
        sedangBerjalan = false;
        break;
      }

      int? indexGame = int.tryParse(inputPilihanGame ?? '');
      if (indexGame == null || indexGame < 1 || indexGame > daftarGame.length) {
        print('\n[!] Pilihan game tidak valid. Silakan coba lagi.\n');
        continue;
      }

      // OBJECT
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

      // OBJECT
      User user = User(userId: userId);

      // Menampilkan daftar nominal
      gameTerpilih.tampilkanDaftarNominal();

      // Memilih nominal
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

      // Memilih metode pembayaran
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

      // POLYMORPHISM
      pembayaranTerpilih.prosesPembayaran(nominalTerpilih.harga);

      // Format Nomor Transaksi Otomatis
      String noTrx = 'TRX-${_counterTransaksi.toString().padLeft(3, '0')}';
      _counterTransaksi++;

      // OBJECT
      Transaction transaksi = Transaction(
        noTransaksi: noTrx,
        game: gameTerpilih,
        user: user,
        nominal: nominalTerpilih,
        paymentMethod: pembayaranTerpilih,
        status: StatusTransaksi.BERHASIL,
      );

      // Menampilkan Detail Transaksi
      transaksi.tampilkanDetailTransaksi();

      stdout.write('Apakah ingin melakukan transaksi lagi? (y/t): ');
      String? konfirmasi = stdin.readLineSync()?.trim().toLowerCase();
      if (konfirmasi != 'y' && konfirmasi != 'ya') {
        print('\nTerima kasih telah berbelanja di GameTopUp! Program selesai.');
        sedangBerjalan = false;
      } else {
        print('\n------------------------------------\n');
      }
    }
  }
}
