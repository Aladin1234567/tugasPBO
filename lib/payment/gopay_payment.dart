// =============================================================================
// INHERITANCE & POLYMORPHISM: GOPAY PAYMENT
// =============================================================================

import 'payment_method.dart';

// INHERITANCE
// CLASS
class GopayPayment extends PaymentMethod {
  // CONSTRUCTOR
  GopayPayment() : super(namaMetode: 'GoPay', biayaAdmin: 0.0);

  // POLYMORPHISM
  @override
  double hitungTotalBayar(double hargaAsli) => hargaAsli + biayaAdmin;

  // POLYMORPHISM
  @override
  void prosesPembayaran(double total) {
    print('Memproses pembayaran via GoPay Instant...');
  }
}
