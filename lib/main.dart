// =============================================================================
// MAIN ENTRY POINT (MODULAR VERSION)
// =============================================================================

import 'services/topup_service.dart';

// FUNCTION / MAIN
void main() {
  // OBJECT: Instansiasi objek TopUpService
  TopUpService app = TopUpService();

  // METHOD: Memanggil method jalankanAplikasi
  app.jalankanAplikasi();
}
