// =============================================================================
// MODEL: TRANSACTION & ENUM STATUS TRANSAKSI
// =============================================================================

import 'game.dart';
import 'nominal.dart';
import 'user.dart';
import '../payment/payment_method.dart';

// ENUM
enum StatusTransaksi {
  BERHASIL,
  GAGAL,
  PENDING
}

// CLASS
class Transaction {
  // ATTRIBUTE / PROPERTY
  // TIPE DATA: String, Game, User, NominalTopUp, PaymentMethod, StatusTransaksi, DateTime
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
  void tampilkanDetailTransaksi() {
    print('\n====================================');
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
    print('Terima kasih telah menggunakan GameTopUp!\n');
  }
}
