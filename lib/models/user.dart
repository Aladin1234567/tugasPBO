// =============================================================================
// MODEL: USER (DENGAN ENKAPSULASI)
// =============================================================================

// CLASS
class User {
  // ATTRIBUTE / PROPERTY
  // ENCAPSULATION: Variabel privat (_)
  // TIPE DATA: String
  String _userId;
  String _username;

  // CONSTRUCTOR
  User({required String userId, String username = 'Pemain'})
      : _userId = userId,
        _username = username;

  // GETTER
  String get userId => _userId;

  // GETTER
  String get username => _username;

  // SETTER
  set userId(String value) {
    if (value.trim().isNotEmpty) {
      _userId = value.trim();
    } else {
      print('Peringatan: User ID tidak boleh kosong!');
    }
  }

  // SETTER
  set username(String value) {
    if (value.trim().isNotEmpty) {
      _username = value.trim();
    }
  }

  // METHOD
  void tampilkanInfoUser() {
    print('User ID: $_userId | Username: $_username');
  }
}
