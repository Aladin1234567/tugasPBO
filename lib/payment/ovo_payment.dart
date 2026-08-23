// =============================================================================
// INHERITANCE & POLYMORPHISM: OVO PAYMENT
// =============================================================================

import 'payment_method.dart';

// INHERITANCE
// CLASS
class OvoPayment extends PaymentMethod {
  // CONSTRUCTOR
  OvoPayment() : super(namaMetode: 'OVO', biayaAdmin: 0.0);

  // POLYMORPHISM
  @override
  double hitungTotalBayar(double hargaAsli) => hargaAsli + biayaAdmin;

  // POLYMORPHISM
  @override
  void prosesPembayaran(double total) {
    print('Memproses pembayaran via Dompet OVO...');
  }
}
