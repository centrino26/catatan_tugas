// =====================================================================
// GARIS BESAR:
// File ini adalah PINTU MASUK aplikasi. Isinya:
//   1) fungsi main() yang menjalankan aplikasi,
//   2) widget TugasApp yang membuat MaterialApp dan mendaftarkan semua
//      NAMED ROUTE (alamat setiap screen).
//
// DETAIL:
// - Kriteria 3 (Navigasi): minimal 4 screen dengan named route yang
//   didaftarkan di MaterialApp -> lihat properti `routes` (ada 5 screen).
// - Kriteria 5 (Modular): file ini hanya mengimpor screen dari folder
//   lain, tidak berisi seluruh aplikasi.
//
// FORMAT KOMENTAR:
// [INTI]   = fungsi baris secara singkat
// [DETAIL] = penjelasan lebih lengkap
// [SYNTAX] = arti penulisan / kata kunci Dart
// =====================================================================

// [INTI]   Mengimpor library Material milik Flutter.
// [DETAIL] Berisi semua widget dasar: MaterialApp, Scaffold, Text, dll.
// [SYNTAX] import 'package:nama_package/file.dart'; -> ambil kode dari package.
import 'package:flutter/material.dart';

// [INTI]   Mengimpor 5 file screen dan file nama route.
// [DETAIL] Karena kode dipisah per folder (modular), main.dart perlu
//          mengimpor file-file itu supaya bisa dipakai di sini.
// [SYNTAX] import 'folder/file.dart'; -> path RELATIF dari file ini.
import 'screens/home_screen.dart';
import 'screens/kategori_screen.dart';
import 'screens/login_screen.dart';
import 'screens/splash_screen.dart';
import 'screens/tambah_tugas_screen.dart';
import 'utils/app_routes.dart';

// [INTI]   Fungsi pertama yang dijalankan saat aplikasi dibuka.
// [DETAIL] Setiap program Dart wajib punya main().
// [SYNTAX] void = fungsi tidak mengembalikan nilai.
void main() {
  // [INTI]   Menjalankan aplikasi dengan widget TugasApp sebagai akar.
  // [DETAIL] runApp() menempelkan widget ke layar.
  // [SYNTAX] const = objek dibuat saat compile, lebih hemat memori.
  runApp(const TugasApp());
}

// [INTI]   Widget utama aplikasi (sering disebut "MyApp").
// [DETAIL] Stateless karena tidak punya data yang berubah; tugasnya hanya
//          mengatur tema dan daftar route.
// [SYNTAX] class A extends B -> class A mewarisi sifat class B.
class TugasApp extends StatelessWidget {
  // [INTI]   Konstruktor TugasApp.
  // [DETAIL] super.key meneruskan key ke class induk (StatelessWidget).
  // [SYNTAX] {} = named parameter (opsional, dipanggil pakai nama).
  const TugasApp({super.key});

  // [INTI]   Method yang menggambar tampilan widget.
  // [DETAIL] Dipanggil Flutter setiap kali widget perlu digambar.
  // [SYNTAX] @override = menimpa method milik class induk.
  //          BuildContext = "alamat" widget di pohon widget.
  @override
  Widget build(BuildContext context) {
    // [INTI]   Mengembalikan MaterialApp sebagai kerangka aplikasi.
    // [DETAIL] MaterialApp menyediakan Navigator, tema, dan ScaffoldMessenger.
    // [SYNTAX] return = mengembalikan nilai dari fungsi.
    return MaterialApp(
      // [INTI]   Judul aplikasi (terlihat di task manager / tab browser).
      // [SYNTAX] properti: nilai, -> named argument.
      title: 'Catatan Tugas',

      // [INTI]   Menyembunyikan pita "DEBUG" di pojok kanan atas.
      // [SYNTAX] bool -> true / false.
      debugShowCheckedModeBanner: false,

      // [INTI]   Mengatur tema warna aplikasi.
      // [DETAIL] colorSchemeSeed membuat satu set warna otomatis dari
      //          warna indigo. useMaterial3 = gaya desain Material terbaru.
      theme: ThemeData(
        colorSchemeSeed: Colors.indigo,
        useMaterial3: true,
      ),

      // [INTI]   Screen pertama yang dibuka saat aplikasi jalan.
      // [DETAIL] AppRoutes.splash bernilai '/'. Jadi aplikasi mulai di Splash.
      // [SYNTAX] NamaClass.namaKonstanta -> akses anggota static.
      initialRoute: AppRoutes.splash,

      // [INTI]   DAFTAR NAMED ROUTE (Kriteria 3).
      // [DETAIL] Map yang memasangkan "nama route" dengan fungsi pembuat
      //          screen. Saat Navigator.pushNamed('/home') dipanggil,
      //          Flutter mencari '/home' di sini lalu membuat HomeScreen.
      // [SYNTAX] { kunci: nilai, ... } = literal Map.
      //          (context) => Widget = fungsi panah (arrow function).
      routes: {
        AppRoutes.splash: (context) => const SplashScreen(),
        AppRoutes.login: (context) => const LoginScreen(),
        AppRoutes.home: (context) => const HomeScreen(),
        AppRoutes.tambah: (context) => const TambahTugasScreen(),
        AppRoutes.kategori: (context) => const KategoriScreen(),
      },
    );
  }
}
