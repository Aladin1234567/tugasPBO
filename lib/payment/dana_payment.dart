// =============================================================================
// INHERITANCE & POLYMORPHISM: DANA PAYMENT
// =============================================================================

import 'payment_method.dart';

// INHERITANCE
// CLASS
class DanaPayment extends PaymentMethod {
  // CONSTRUCTOR
  DanaPayment() : super(namaMetode: 'Dana', biayaAdmin: 0.0);

  // POLYMORPHISM
  @override
  double hitungTotalBayar(double hargaAsli) => hargaAsli + biayaAdmin;

  // POLYMORPHISM
  @override
  void prosesPembayaran(double total) {
    print('Memproses pembayaran via Saldo DANA...');
  }
}
