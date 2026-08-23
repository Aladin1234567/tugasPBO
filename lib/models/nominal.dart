// =============================================================================
// MODEL: NOMINAL TOP UP
// =============================================================================

// CLASS
// Class digunakan sebagai blueprint untuk membuat object nominal top up.
class NominalTopUp {
  // ATTRIBUTE / PROPERTY
  // TIPE DATA: String dan double
  final String namaPaket;
  final double harga;

  // CONSTRUCTOR
  NominalTopUp({
    required this.namaPaket,
    required this.harga,
  });

  // METHOD
  String formatNominal() {
    return '$namaPaket - Rp${harga.toInt()}';
  }
}
