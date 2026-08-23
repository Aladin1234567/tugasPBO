// =============================================================================
// ABSTRACTION: ABSTRACT CLASS METODE PEMBAYARAN
// =============================================================================

// ABSTRACTION
// CLASS
abstract class PaymentMethod {
  // ATTRIBUTE
  // TIPE DATA: String dan double
  final String namaMetode;
  final double biayaAdmin;

  // CONSTRUCTOR
  PaymentMethod({
    required this.namaMetode,
    this.biayaAdmin = 0.0,
  });

  // METHOD (Abstract Method)
  double hitungTotalBayar(double hargaAsli);

  // METHOD (Abstract Method)
  void prosesPembayaran(double total);
}
