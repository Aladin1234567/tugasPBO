// =============================================================================
//                             ALADIN STORE
//            WEBSITE TOP UP GAME RESMI & TERPERCAYA (WEB EDITION)
//       PENERAPAN LENGKAP PEMROGRAMAN BERORIENTASI OBJEK (PBO/OOP) DART
//                            BERJALAN DI GOOGLE CHROME
// =============================================================================
//
// DAFTAR KONSEP PBO YANG DIMUAT DALAM KODE INI:
// 1. Tipe Data (int, double, String, bool, List, enum)
// 2. Variabel & Konstanta (var, final, const, private variable _)
// 3. Class & Objek (Instansiasi model game, nominal, user, transaksi)
// 4. Constructor (Parameterized, Super Constructor)
// 5. Enkapsulasi (Private variables _userId, _whatsapp, Getter & Setter)
// 6. Pewarisan / Inheritance (extends PaymentMethod)
// 7. Polimorfisme / Method Overriding (@override)
// 8. Abstract Class & Interface (PaymentMethod)
// 9. Method / Fungsi (Void, Return Value, Static, Async/Await)
// 10. Collections (List<Game>, List<NominalTopUp>, List<PaymentMethod>)
// 11. DOM Manipulation & Event Handling di Dart Browser (dart:html)
// =============================================================================

import 'dart:html';

// =============================================================================
// 1. ENUM (TIPE DATA ENUMERASI)
// Penjelasan: Enum digunakan untuk mendefinisikan himpunan nilai konstan tetap.
// =============================================================================
// ENUM
// TIPE DATA: Enum StatusTransaksi
enum StatusTransaksi {
  BERHASIL,
  GAGAL,
  PENDING
}

// =============================================================================
// 2. CLASS NOMINAL TOP UP (MODEL DATA PAKET NOMINAL)
// =============================================================================
// CLASS
// Class digunakan sebagai blueprint untuk membuat object nominal item.
class NominalTopUp {
  // ATTRIBUTE / PROPERTY
  // TIPE DATA: String dan double
  final String namaPaket;
  final double harga;
  final String gemIcon;

  // CONSTRUCTOR
  NominalTopUp({
    required this.namaPaket,
    required this.harga,
    this.gemIcon = '💎',
  });

  // METHOD
  String formatNominal() => '$namaPaket - Rp${harga.toInt()}';
}

// =============================================================================
// 3. CLASS GAME (MODEL DATA GAME & DAFTAR POSTER)
// =============================================================================
// CLASS
class Game {
  // ATTRIBUTE / PROPERTY
  // TIPE DATA: String dan List
  // LIST
  final String id;
  final String nama;
  final String publisher;
  final String posterPath;
  final List<NominalTopUp> daftarNominal;

  // CONSTRUCTOR
  Game({
    required this.id,
    required this.nama,
    required this.publisher,
    required this.posterPath,
    required this.daftarNominal,
  });
}

// =============================================================================
// 4. CLASS USER & ENKAPSULASI (ENCAPSULATION)
// Penjelasan:
// - Atribut dibuat privat menggunakan tanda garis bawah (_) agar data terlindungi.
// - Pintu akses baca dan tulis dikontrol melalui Getter dan Setter dengan validasi.
// =============================================================================
// CLASS
class User {
  // ATTRIBUTE / PROPERTY
  // ENCAPSULATION
  // TIPE DATA: String
  String _userId;
  String _serverZone;
  String _whatsapp;

  // CONSTRUCTOR
  User({
    required String userId,
    String serverZone = '',
    String whatsapp = '',
  })  : _userId = userId,
        _serverZone = serverZone,
        _whatsapp = whatsapp;

  // GETTER
  String get userId => _userId;
  String get serverZone => _serverZone;
  String get whatsapp => _whatsapp;

  // SETTER
  set userId(String value) {
    if (value.trim().isNotEmpty) {
      _userId = value.trim();
    }
  }

  // SETTER
  set serverZone(String value) {
    _serverZone = value.trim();
  }

  // SETTER
  set whatsapp(String value) {
    if (value.trim().isNotEmpty) {
      _whatsapp = value.trim();
    }
  }
}

// =============================================================================
// 5. ABSTRACTION (ABSTRACT CLASS METODE PEMBAYARAN)
// Penjelasan:
// - Abstract class PaymentMethod bertindak sebagai kontrak / interface.
// - Wajib diturunkan dan diimplementasikan oleh subclass metode pembayaran konkret.
// =============================================================================
// ABSTRACTION
// CLASS
abstract class PaymentMethod {
  // ATTRIBUTE
  // TIPE DATA: String dan double
  final String id;
  final String namaMetode;
  final String icon;
  final String kategori;
  final double biayaAdmin;

  // CONSTRUCTOR
  PaymentMethod({
    required this.id,
    required this.namaMetode,
    required this.icon,
    required this.kategori,
    this.biayaAdmin = 0.0,
  });

  // METHOD (Abstract Method)
  double hitungTotalBayar(double hargaAsli);

  // METHOD (Abstract Method)
  void prosesPembayaran(double total);
}

// =============================================================================
// 6. INHERITANCE (PEWARISAN) & POLYMORPHISM (POLIMORFISME)
// =============================================================================

// INHERITANCE
// CLASS
class DanaPayment extends PaymentMethod {
  // CONSTRUCTOR
  DanaPayment()
      : super(
          id: 'dana',
          namaMetode: 'DANA',
          icon: '💙',
          kategori: 'E-Wallet',
          biayaAdmin: 0.0,
        );

  // POLYMORPHISM
  @override
  double hitungTotalBayar(double hargaAsli) => hargaAsli + biayaAdmin;

  // POLYMORPHISM
  @override
  void prosesPembayaran(double total) {
    print('Memproses pembayaran DANA Instan: Rp${total.toInt()}');
  }
}

// INHERITANCE
// CLASS
class OvoPayment extends PaymentMethod {
  // CONSTRUCTOR
  OvoPayment()
      : super(
          id: 'ovo',
          namaMetode: 'OVO',
          icon: '💜',
          kategori: 'E-Wallet',
          biayaAdmin: 0.0,
        );

  // POLYMORPHISM
  @override
  double hitungTotalBayar(double hargaAsli) => hargaAsli + biayaAdmin;

  // POLYMORPHISM
  @override
  void prosesPembayaran(double total) {
    print('Memproses pembayaran OVO Cash: Rp${total.toInt()}');
  }
}

// INHERITANCE
// CLASS
class GopayPayment extends PaymentMethod {
  // CONSTRUCTOR
  GopayPayment()
      : super(
          id: 'gopay',
          namaMetode: 'GoPay',
          icon: '💚',
          kategori: 'E-Wallet',
          biayaAdmin: 0.0,
        );

  // POLYMORPHISM
  @override
  double hitungTotalBayar(double hargaAsli) => hargaAsli + biayaAdmin;

  // POLYMORPHISM
  @override
  void prosesPembayaran(double total) {
    print('Memproses pembayaran GoPay QRIS: Rp${total.toInt()}');
  }
}

// INHERITANCE
// CLASS
class BankTransferPayment extends PaymentMethod {
  // CONSTRUCTOR
  BankTransferPayment()
      : super(
          id: 'bank_va',
          namaMetode: 'Transfer Bank (VA BCA/Mandiri/BRI)',
          icon: '🏦',
          kategori: 'Virtual Account',
          biayaAdmin: 1000.0,
        );

  // POLYMORPHISM
  @override
  double hitungTotalBayar(double hargaAsli) => hargaAsli + biayaAdmin;

  // POLYMORPHISM
  @override
  void prosesPembayaran(double total) {
    print('Membuat kode Virtual Account (VA) Bank: Rp${total.toInt()}');
  }
}

// =============================================================================
// 7. CLASS TRANSACTION (MODEL DATA TRANSAKSI LENGKAP)
// =============================================================================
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
}

// =============================================================================
// 8. CONTROLLER APLIKASI WEB ALADIN STORE
// =============================================================================
// CLASS
class AladinStoreApp {
  // ATTRIBUTE / PROPERTY
  // LIST
  final List<Game> daftarGame = [];
  final List<PaymentMethod> daftarPembayaran = [];
  final List<Transaction> riwayatTransaksi = [];

  // OBJECT
  Game? gameTerpilih;
  NominalTopUp? nominalTerpilih;
  PaymentMethod? pembayaranTerpilih;

  // VARIABLE
  // TIPE DATA: int
  int _counterTransaksi = 1;

  // CONSTRUCTOR
  AladinStoreApp() {
    _inisialisasiData();
  }

  // METHOD
  void inisialisasi() {
    _renderGamesPosterGrid();
    _renderPaymentCardsGrid();
    _setupEventListeners();
    _updateCheckoutSummary();
  }

  // METHOD PRIVAT
  void _inisialisasiData() {
    // 1. Mobile Legends
    daftarGame.add(Game(
      id: 'mlbb',
      nama: 'Mobile Legends: Bang Bang',
      publisher: 'Moonton Games',
      posterPath: 'images/mlbb.jpg',
      daftarNominal: [
        NominalTopUp(namaPaket: '86 Diamonds', harga: 20000),
        NominalTopUp(namaPaket: '172 Diamonds', harga: 40000),
        NominalTopUp(namaPaket: '257 Diamonds', harga: 60000),
        NominalTopUp(namaPaket: '706 Diamonds', harga: 150000),
        NominalTopUp(namaPaket: 'Weekly Diamond Pass', harga: 28000, gemIcon: '🎫'),
        NominalTopUp(namaPaket: 'Twilight Pass', harga: 140000, gemIcon: '👑'),
      ],
    ));

    // 2. Free Fire
    daftarGame.add(Game(
      id: 'ff',
      nama: 'Free Fire MAX',
      publisher: 'Garena International',
      posterPath: 'images/ff.jpg',
      daftarNominal: [
        NominalTopUp(namaPaket: '100 Diamonds', harga: 15000),
        NominalTopUp(namaPaket: '310 Diamonds', harga: 45000),
        NominalTopUp(namaPaket: '520 Diamonds', harga: 75000),
        NominalTopUp(namaPaket: '1060 Diamonds', harga: 150000),
        NominalTopUp(namaPaket: 'Membership Mingguan', harga: 30000, gemIcon: '🎟️'),
      ],
    ));

    // 3. PUBG Mobile
    daftarGame.add(Game(
      id: 'pubg',
      nama: 'PUBG Mobile',
      publisher: 'Level Infinite / Krafton',
      posterPath: 'images/pubg.jpg',
      daftarNominal: [
        NominalTopUp(namaPaket: '60 UC', harga: 15000, gemIcon: '💵'),
        NominalTopUp(namaPaket: '325 UC', harga: 75000, gemIcon: '💵'),
        NominalTopUp(namaPaket: '660 UC', harga: 150000, gemIcon: '💵'),
        NominalTopUp(namaPaket: '1800 UC', harga: 375000, gemIcon: '💵'),
        NominalTopUp(namaPaket: 'Royale Pass Pack', harga: 155000, gemIcon: '🎖️'),
      ],
    ));

    // 4. Valorant
    daftarGame.add(Game(
      id: 'valorant',
      nama: 'Valorant',
      publisher: 'Riot Games',
      posterPath: 'images/valorant.jpg',
      daftarNominal: [
        NominalTopUp(namaPaket: '475 Points', harga: 50000, gemIcon: '🎯'),
        NominalTopUp(namaPaket: '1000 Points', harga: 100000, gemIcon: '🎯'),
        NominalTopUp(namaPaket: '2050 Points', harga: 200000, gemIcon: '🎯'),
        NominalTopUp(namaPaket: '3650 Points', harga: 350000, gemIcon: '🎯'),
      ],
    ));

    // 5. Genshin Impact
    daftarGame.add(Game(
      id: 'genshin',
      nama: 'Genshin Impact',
      publisher: 'HoYoverse / Cognosphere',
      posterPath: 'images/genshin.jpg',
      daftarNominal: [
        NominalTopUp(namaPaket: '60 Genesis Crystals', harga: 16000, gemIcon: '✨'),
        NominalTopUp(namaPaket: '300+30 Genesis Crystals', harga: 79000, gemIcon: '✨'),
        NominalTopUp(namaPaket: '980+110 Genesis Crystals', harga: 250000, gemIcon: '✨'),
        NominalTopUp(namaPaket: 'Blessing of the Welkin Moon', harga: 79000, gemIcon: '🌙'),
      ],
    ));

    // Metode Pembayaran Polimorfik
    daftarPembayaran.add(DanaPayment());
    daftarPembayaran.add(OvoPayment());
    daftarPembayaran.add(GopayPayment());
    daftarPembayaran.add(BankTransferPayment());

    // Pilihan Default Awal
    gameTerpilih = daftarGame[0];
    nominalTerpilih = gameTerpilih?.daftarNominal[0];
    pembayaranTerpilih = daftarPembayaran[0];
  }

  // METHOD
  void _setupEventListeners() {
    // Tombol Beli Sekarang
    querySelector('#btn-checkout-submit')?.onClick.listen((_) => _prosesPembelian());

    // Tombol Tutup Struk Modal
    querySelector('#btn-close-receipt')?.onClick.listen((_) {
      querySelector('#receipt-modal')?.classes.remove('show');
    });

    // Input Perubahan ID
    querySelector('#input-user-id')?.onInput.listen((_) => _updateCheckoutSummary());
  }

  // METHOD
  void _renderGamesPosterGrid() {
    Element? container = querySelector('#games-poster-grid');
    if (container == null) return;
    container.innerHtml = '';

    for (var g in daftarGame) {
      DivElement card = DivElement()..className = 'game-poster-card';
      if (g == gameTerpilih) card.classes.add('selected');

      card.innerHtml = '''
        <div class="game-poster-img-box">
          <img src="${g.posterPath}" alt="${g.nama}" class="game-poster-img">
        </div>
        <div class="game-poster-info">
          <div class="game-publisher">${g.publisher}</div>
          <div class="game-name">${g.nama}</div>
          <div class="game-status-badge">⚡ Instant 1-3 Detik</div>
        </div>
      ''';

      card.onClick.listen((_) {
        gameTerpilih = g;
        nominalTerpilih = g.daftarNominal[0]; // Reset nominal ke item pertama game terpilih
        _renderGamesPosterGrid();
        _renderNominalCardsGrid();
        _renderPaymentCardsGrid();
        _updateCheckoutSummary();
      });

      container.append(card);
    }

    _renderNominalCardsGrid();
  }

  // METHOD
  void _renderNominalCardsGrid() {
    Element? container = querySelector('#nominal-cards-grid');
    if (container == null || gameTerpilih == null) return;
    container.innerHtml = '';

    for (var nom in gameTerpilih!.daftarNominal) {
      DivElement card = DivElement()..className = 'nominal-card';
      if (nom == nominalTerpilih) card.classes.add('selected');

      card.innerHtml = '''
        <div class="nom-icon-title">
          <span class="nom-gem-icon">${nom.gemIcon}</span>
          <span class="nom-package-title">${nom.namaPaket}</span>
        </div>
        <div class="nom-price">Rp${nom.harga.toInt()}</div>
      ''';

      card.onClick.listen((_) {
        nominalTerpilih = nom;
        _renderNominalCardsGrid();
        _renderPaymentCardsGrid();
        _updateCheckoutSummary();
      });

      container.append(card);
    }
  }

  // METHOD
  void _renderPaymentCardsGrid() {
    Element? container = querySelector('#payment-cards-grid');
    if (container == null) return;
    container.innerHtml = '';

    double nominalHarga = nominalTerpilih?.harga ?? 0.0;

    for (var pay in daftarPembayaran) {
      DivElement card = DivElement()..className = 'payment-card';
      if (pay == pembayaranTerpilih) card.classes.add('selected');

      double total = pay.hitungTotalBayar(nominalHarga);
      String feeDesc = (pay.biayaAdmin > 0)
          ? '+Biaya Admin Rp${pay.biayaAdmin.toInt()}'
          : 'Bebas Biaya Admin (0%)';

      card.innerHtml = '''
        <div class="pay-left">
          <div class="pay-icon-box">${pay.icon}</div>
          <div>
            <div class="pay-name">${pay.namaMetode}</div>
            <div class="pay-fee-desc">$feeDesc</div>
          </div>
        </div>
        <div class="pay-right-price">Rp${total.toInt()}</div>
      ''';

      card.onClick.listen((_) {
        pembayaranTerpilih = pay;
        _renderPaymentCardsGrid();
        _updateCheckoutSummary();
      });

      container.append(card);
    }
  }

  // METHOD
  void _updateCheckoutSummary() {
    if (nominalTerpilih == null || pembayaranTerpilih == null || gameTerpilih == null) return;

    double total = pembayaranTerpilih!.hitungTotalBayar(nominalTerpilih!.harga);
    querySelector('#checkout-total-price')?.text = 'Rp${total.toInt()}';
    querySelector('#checkout-item-desc')?.text = '${gameTerpilih!.nama} - ${nominalTerpilih!.namaPaket} (${pembayaranTerpilih!.namaMetode})';
  }

  // METHOD
  void _prosesPembelian() {
    String userId = (querySelector('#input-user-id') as InputElement?)?.value?.trim() ?? '';
    String serverZone = (querySelector('#input-server-id') as InputElement?)?.value?.trim() ?? '';
    String wa = (querySelector('#input-whatsapp') as InputElement?)?.value?.trim() ?? '';

    if (userId.isEmpty) {
      window.alert('Harap isi User ID Akun Game Anda!');
      return;
    }

    if (wa.isEmpty) {
      window.alert('Harap masukkan nomor WhatsApp aktif untuk bukti transaksi!');
      return;
    }

    if (gameTerpilih == null || nominalTerpilih == null || pembayaranTerpilih == null) {
      window.alert('Silakan pilih Game, Nominal, dan Metode Pembayaran!');
      return;
    }

    // Instansiasi Objek User dengan Enkapsulasi
    User user = User(
      userId: userId,
      serverZone: serverZone,
      whatsapp: wa,
    );

    // Polimorfisme pemrosesan pembayaran
    pembayaranTerpilih!.prosesPembayaran(nominalTerpilih!.harga);

    // Nomor Transaksi Otomatis
    String noTrx = 'ALADIN-TRX-${_counterTransaksi.toString().padLeft(4, '0')}';
    _counterTransaksi++;

    // Instansiasi Objek Transaksi
    Transaction trx = Transaction(
      noTransaksi: noTrx,
      game: gameTerpilih!,
      user: user,
      nominal: nominalTerpilih!,
      paymentMethod: pembayaranTerpilih!,
      status: StatusTransaksi.BERHASIL,
    );

    riwayatTransaksi.add(trx);

    _tampilkanModalStruk(trx);
    _renderRiwayatTable();
  }

  // METHOD
  void _tampilkanModalStruk(Transaction trx) {
    double totalBayar = trx.paymentMethod.hitungTotalBayar(trx.nominal.harga);
    String idLengkap = (trx.user.serverZone.isNotEmpty)
        ? '${trx.user.userId} ${trx.user.serverZone}'
        : trx.user.userId;

    Element? details = querySelector('#receipt-details');
    if (details != null) {
      details.innerHtml = '''
        <div class="receipt-row"><span>No. Invoice:</span><span><strong>${trx.noTransaksi}</strong></span></div>
        <div class="receipt-row"><span>Waktu Transaksi:</span><span>${trx.waktuTransaksi.toString().substring(0, 19)}</span></div>
        <div class="receipt-row"><span>Game:</span><span>${trx.game.nama}</span></div>
        <div class="receipt-row"><span>User ID Akun:</span><span><strong>$idLengkap</strong></span></div>
        <div class="receipt-row"><span>Nomor WhatsApp:</span><span>${trx.user.whatsapp}</span></div>
        <div class="receipt-line"></div>
        <div class="receipt-row"><span>Item Pembelian:</span><span>${trx.nominal.namaPaket}</span></div>
        <div class="receipt-row"><span>Harga Item:</span><span>Rp${trx.nominal.harga.toInt()}</span></div>
        ${(trx.paymentMethod.biayaAdmin > 0) ? '<div class="receipt-row"><span>Biaya Admin Sistem:</span><span>Rp${trx.paymentMethod.biayaAdmin.toInt()}</span></div>' : ''}
        <div class="receipt-row receipt-total-row"><span>TOTAL DIBAYAR:</span><span>Rp${totalBayar.toInt()}</span></div>
        <div class="receipt-row"><span>Metode Pembayaran:</span><span>${trx.paymentMethod.namaMetode}</span></div>
        <div class="receipt-row" style="margin-top:10px;"><span style="color:#10b981; font-weight:bold;">Status Pengiriman:</span><span style="color:#10b981; font-weight:900;">⚡ ${trx.status.name} (1-3 Detik)</span></div>
      ''';
    }

    querySelector('#receipt-modal')?.classes.add('show');
  }

  // METHOD
  void _renderRiwayatTable() {
    Element? tbody = querySelector('#history-table-body');
    if (tbody == null) return;
    tbody.innerHtml = '';

    querySelector('#badge-total-history')?.text = '${riwayatTransaksi.length} Transaksi';

    for (var trx in riwayatTransaksi.reversed) {
      double total = trx.paymentMethod.hitungTotalBayar(trx.nominal.harga);
      String idDisplay = (trx.user.serverZone.isNotEmpty)
          ? '${trx.user.userId} ${trx.user.serverZone}'
          : trx.user.userId;

      TableRowElement row = TableRowElement();
      row.innerHtml = '''
        <td><strong>${trx.noTransaksi}</strong></td>
        <td>${trx.waktuTransaksi.toString().substring(11, 19)}</td>
        <td>${trx.game.nama}</td>
        <td>$idDisplay</td>
        <td>${trx.nominal.namaPaket}</td>
        <td><strong>Rp${total.toInt()}</strong></td>
        <td>${trx.paymentMethod.namaMetode}</td>
        <td><span class="badge" style="background:#10b981; color:white; font-size:11px; padding:3px 8px; border-radius:4px;">${trx.status.name}</span></td>
      ''';
      tbody.append(row);
    }
  }
}

// =============================================================================
// 9. ENTRY POINT UTAMA DART WEB
// =============================================================================
void main() {
  // OBJECT: Instansiasi objek utama AladinStoreApp
  AladinStoreApp app = AladinStoreApp();

  // METHOD: Inisialisasi aplikasi
  app.inisialisasi();
}
