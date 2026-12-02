// =====================================================================
// GARIS BESAR:
// File ini menyimpan NAMA-NAMA ROUTE (alamat screen) sebagai konstanta.
// Tujuannya agar di seluruh aplikasi cukup menulis AppRoutes.home,
// bukan mengetik string '/home' berulang-ulang (mencegah salah ketik).
//
// DETAIL:
// - Dipakai di main.dart (pendaftaran route) dan di semua pemanggilan
//   Navigator.pushNamed / pushReplacementNamed.
// =====================================================================

// [INTI]   Class penampung nama-nama route.
// [DETAIL] Tidak perlu dibuat objeknya, cukup dipanggil AppRoutes.xxx.
// [SYNTAX] class NamaClass { ... }
class AppRoutes {
  // [INTI]   Route untuk SplashScreen.
  // [DETAIL] '/' adalah route awal / beranda.
  // [SYNTAX] static = milik class, bukan milik objek.
  //          const  = nilai tetap yang ditentukan saat compile.
  static const String splash = '/';

  // [INTI]   Route untuk LoginScreen.
  static const String login = '/login';

  // [INTI]   Route untuk HomeScreen.
  static const String home = '/home';

  // [INTI]   Route untuk TambahTugasScreen.
  static const String tambah = '/tambah';

  // [INTI]   Route untuk KategoriScreen.
  static const String kategori = '/kategori';
}
