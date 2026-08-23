// =============================================================================
// INHERITANCE & POLYMORPHISM: BANK TRANSFER PAYMENT
// =============================================================================

import 'payment_method.dart';

// INHERITANCE
// CLASS
class BankTransferPayment extends PaymentMethod {
  // CONSTRUCTOR
  BankTransferPayment()
      : super(namaMetode: 'Transfer Bank (Virtual Account)', biayaAdmin: 1000.0);

  // POLYMORPHISM
  @override
  double hitungTotalBayar(double hargaAsli) => hargaAsli + biayaAdmin;

  // POLYMORPHISM
  @override
  void prosesPembayaran(double total) {
    print('Membuat kode Virtual Account (VA) Transfer Bank...');
  }
}
