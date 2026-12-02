// =====================================================================
// GARIS BESAR:
// SplashScreen = layar pembuka yang tampil 2 detik, lalu OTOMATIS pindah
// ke LoginScreen memakai pushReplacementNamed, sehingga user TIDAK bisa
// kembali ke splash dengan tombol back.
//
// DETAIL:
// - StatefulWidget karena butuh initState() (memulai Timer) dan
//   dispose() (membatalkan Timer).
// - Kriteria 2: memakai Stack (ikon ditumpuk di atas lingkaran) dan
//   SingleChildScrollView agar tidak overflow saat landscape.
// - Kriteria 3: memakai pushReplacementNamed.
// =====================================================================

// [INTI]   Mengimpor library async milik Dart.
// [DETAIL] Dibutuhkan untuk memakai class Timer.
// [SYNTAX] 'dart:xxx' = library bawaan Dart.
import 'dart:async';

// [INTI]   Mengimpor widget Material Flutter.
import 'package:flutter/material.dart';

// [INTI]   Mengimpor nama-nama route.
import '../utils/app_routes.dart';

// [INTI]   Bagian WIDGET dari SplashScreen (StatefulWidget).
// [DETAIL] StatefulWidget selalu terdiri dari 2 class: widget & State.
//          Class ini hanya bertugas membuat State-nya.
// [SYNTAX] extends StatefulWidget -> widget yang punya state.
class SplashScreen extends StatefulWidget {
  // [INTI]   Konstruktor.
  // [SYNTAX] super.key = meneruskan key ke class induk.
  const SplashScreen({super.key});

  // [INTI]   Membuat objek State untuk widget ini.
  // [DETAIL] Flutter memanggil ini sekali saat widget pertama dibuat.
  // [SYNTAX] => = fungsi singkat yang langsung mengembalikan nilai.
  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

// [INTI]   Bagian STATE dari SplashScreen (tempat data & build).
// [DETAIL] Objek ini bertahan selama screen tampil.
// [SYNTAX] _ di depan nama = private (hanya bisa dipakai di file ini).
//          State<SplashScreen> = state milik widget SplashScreen.
class _SplashScreenState extends State<SplashScreen> {
  // [INTI]   Variabel penyimpan Timer.
  // [DETAIL] Disimpan supaya bisa dibatalkan di dispose().
  // [SYNTAX] Timer? = boleh bernilai null (nullable).
  Timer? _timer;

  // [INTI]   Dipanggil SEKALI saat screen pertama kali dibuat.
  // [DETAIL] Tempat yang tepat untuk memulai Timer.
  // [SYNTAX] @override = menimpa method milik State.
  @override
  void initState() {
    // [INTI]   Menjalankan initState milik class induk.
    // [DETAIL] Wajib dipanggil paling awal.
    // [SYNTAX] super = merujuk ke class induk.
    super.initState();

    // [INTI]   Memulai Timer 2 detik.
    // [DETAIL] Setelah 2 detik, fungsi di dalam () { ... } dijalankan.
    // [SYNTAX] Timer(durasi, callback). Duration(seconds: 2) = 2 detik.
    _timer = Timer(const Duration(seconds: 2), () {
      // [INTI]   Berhenti jika screen sudah tidak ada.
      // [DETAIL] mounted = true jika State masih terpasang di layar.
      //          Mencegah error memakai context yang sudah dibuang.
      // [SYNTAX] ! = operator logika NOT (membalik true/false).
      if (!mounted) return;

      // [INTI]   Pindah ke LoginScreen dan MEMBUANG splash dari tumpukan.
      // [DETAIL] Karena splash dibuang, tombol back di Login tidak akan
      //          kembali ke splash. (Kriteria 3: pushReplacementNamed)
      // [SYNTAX] Navigator.pushReplacementNamed(context, namaRoute)
      Navigator.pushReplacementNamed(context, AppRoutes.login);
    });
  }

  // [INTI]   Dipanggil saat screen dihancurkan / ditutup.
  // [DETAIL] Membersihkan Timer agar tidak berjalan setelah screen hilang.
  @override
  void dispose() {
    // [INTI]   Membatalkan Timer.
    // [SYNTAX] ?. = panggil method hanya jika objek tidak null.
    _timer?.cancel();

    // [INTI]   Menjalankan dispose milik class induk (wajib, di akhir).
    super.dispose();
  }

  // [INTI]   Menggambar tampilan SplashScreen.
  @override
  Widget build(BuildContext context) {
    // [INTI]   Scaffold = kerangka dasar satu halaman.
    // [DETAIL] Menyediakan area body, appBar, floatingActionButton, dll.
    return Scaffold(
      // [INTI]   Warna latar belakang halaman.
      backgroundColor: Colors.indigo,

      // [INTI]   Isi halaman, diletakkan di tengah layar.
      // [SYNTAX] Center = widget yang memposisikan anaknya di tengah.
      body: Center(
        // [INTI]   Membuat isi bisa digulir.
        // [DETAIL] Mencegah OVERFLOW saat layar pendek (landscape). (Kriteria 2)
        child: SingleChildScrollView(
          // [INTI]   Menyusun widget dari atas ke bawah. (Kriteria 2: Column)
          child: Column(
            // [INTI]   Tinggi Column secukupnya sesuai isi.
            // [SYNTAX] MainAxisSize.min = sekecil mungkin.
            mainAxisSize: MainAxisSize.min,

            // [SYNTAX] children: [ ... ] = daftar widget anak.
            children: [
              // [INTI]   STACK: menumpuk widget di atas widget lain. (Kriteria 2)
              // [DETAIL] Anak pertama = lapisan paling bawah (lingkaran),
              //          anak kedua = lapisan di atasnya (ikon).
              Stack(
                // [INTI]   Semua lapisan diletakkan di tengah.
                alignment: Alignment.center,
                children: [
                  // [INTI]   Lapisan bawah: lingkaran putih transparan.
                  // [SYNTAX] Container = kotak serbaguna (ukuran, warna, bentuk).
                  Container(
                    width: 110,
                    height: 110,
                    // [INTI]   Dekorasi: warna & bentuk lingkaran.
                    // [SYNTAX] Colors.white24 = putih dengan transparansi 24%.
                    decoration: const BoxDecoration(
                      color: Colors.white24,
                      shape: BoxShape.circle,
                    ),
                  ),

                  // [INTI]   Lapisan atas: ikon checklist.
                  // [SYNTAX] Icon(jenisIkon, size: ukuran, color: warna)
                  const Icon(Icons.checklist, size: 60, color: Colors.white),
                ],
              ),

              // [INTI]   Jarak kosong vertikal 16 piksel.
              // [SYNTAX] SizedBox = kotak kosong berukuran tertentu.
              const SizedBox(height: 16),

              // [INTI]   Teks nama aplikasi.
              // [SYNTAX] Text('isi', style: TextStyle(...))
              const Text(
                'Catatan Tugas',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 26,
                  fontWeight: FontWeight.bold, // huruf tebal
                ),
              ),

              // [INTI]   Jarak kosong 24 piksel.
              const SizedBox(height: 24),

              // [INTI]   Animasi loading berputar.
              const CircularProgressIndicator(color: Colors.white),
            ],
          ),
        ),
      ),
    );
  }
}
