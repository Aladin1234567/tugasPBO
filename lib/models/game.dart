// =============================================================================
// MODEL: GAME
// =============================================================================

import 'nominal.dart';

// CLASS
class Game {
  // ATTRIBUTE / PROPERTY
  // TIPE DATA: String dan List
  // LIST
  final String nama;
  final List<NominalTopUp> daftarNominal;

  // CONSTRUCTOR
  Game({
    required this.nama,
    required this.daftarNominal,
  });

  // METHOD
  void tampilkanDaftarNominal() {
    print('\nPilih nominal:');
    // LOOPING
    for (int i = 0; i < daftarNominal.length; i++) {
      print('${i + 1}. ${daftarNominal[i].formatNominal()}');
    }
  }
}
