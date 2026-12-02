// =====================================================================
// GARIS BESAR:
// StatistikHeader = kotak ringkasan di atas daftar tugas: jumlah Total,
// Selesai, Sisa, dan teks progres.
//
// DETAIL (kriteria di file ini):
// - Kriteria 1: 2 StatelessWidget buatan sendiri (StatistikHeader dan
//   _AngkaStatistik). Angka dikirim dari HomeScreen; saat HomeScreen
//   memanggil setState, header ini dibuat ulang dengan angka terbaru.
// - Kriteria 2: Row + Expanded + Column.
// - Kriteria 5: operator perbandingan (>, ==), logika (&&), ternary,
//   interpolasi string.
// =====================================================================

// [INTI]   Mengimpor widget Material Flutter.
import 'package:flutter/material.dart';

// [INTI]   Widget kotak statistik (StatelessWidget). (Kriteria 1)
class StatistikHeader extends StatelessWidget {
  // [INTI]   Jumlah seluruh tugas.
  // [SYNTAX] int = bilangan bulat.
  final int total;

  // [INTI]   Jumlah tugas yang sudah selesai.
  final int selesai;

  // [INTI]   Konstruktor: total & selesai wajib dikirim dari luar.
  const StatistikHeader({
    super.key,
    required this.total,
    required this.selesai,
  });

  // [INTI]   Menggambar kotak statistik.
  @override
  Widget build(BuildContext context) {
    // [INTI]   Menghitung tugas yang belum selesai.
    // [SYNTAX] - = operator pengurangan.
    final int sisa = total - selesai;

    // [INTI]   Cek apakah SEMUA tugas sudah selesai. (Kriteria 5)
    // [DETAIL] Benar jika ada tugas (total > 0) DAN semuanya selesai
    //          (selesai == total). Syarat total > 0 mencegah tulisan
    //          "beres" muncul saat list kosong.
    // [SYNTAX] > dan == = operator perbandingan. && = operator logika DAN.
    final bool semuaBeres = total > 0 && selesai == total;

    // [INTI]   Menghitung persentase progres.
    // [DETAIL] Jika total 0, hasilnya 0 (mencegah pembagian dengan nol).
    // [SYNTAX] ~/ = pembagian bilangan bulat (hasil dibulatkan ke bawah).
    final int persen = total == 0 ? 0 : (selesai * 100 ~/ total);

    // [INTI]   Jarak di sekeliling kartu.
    return Padding(
      padding: const EdgeInsets.fromLTRB(12, 12, 12, 8),
      // [INTI]   Kartu berwarna lembut sesuai tema.
      child: Card(
        // [SYNTAX] colorScheme.primaryContainer = warna latar dari tema.
        color: Theme.of(context).colorScheme.primaryContainer,
        child: Padding(
          padding: const EdgeInsets.all(12),
          // [INTI]   Susun menurun: baris angka, lalu teks progres.
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // [INTI]   Baris berisi 3 angka. (Kriteria 2: Row)
              Row(
                children: [
                  // [INTI]   Expanded membagi lebar Row menjadi 3 bagian sama.
                  // [DETAIL] _AngkaStatistik dipakai ulang 3 kali.
                  Expanded(child: _AngkaStatistik(label: 'Total', angka: total)),
                  Expanded(child: _AngkaStatistik(label: 'Selesai', angka: selesai)),
                  Expanded(child: _AngkaStatistik(label: 'Sisa', angka: sisa)),
                ],
              ),

              // [INTI]   Jarak 8 piksel.
              const SizedBox(height: 8),

              // [INTI]   Teks progres. (Kriteria 5: ternary + interpolasi)
              // [DETAIL] Jika semua beres -> ucapan selamat, jika belum ->
              //          tampilkan persen, misalnya "Progres: 25%".
              Text(
                semuaBeres ? 'Semua tugas beres! 🎉' : 'Progres: $persen%',
                style: const TextStyle(fontWeight: FontWeight.w500),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// [INTI]   Widget kecil: angka besar + label di bawahnya.
// [DETAIL] StatelessWidget private, dipakai ulang 3 kali di Row atas.
// [SYNTAX] _ di depan nama = hanya bisa dipakai di file ini.
class _AngkaStatistik extends StatelessWidget {
  // [INTI]   Teks label ('Total', 'Selesai', 'Sisa').
  final String label;

  // [INTI]   Angka yang ditampilkan.
  final int angka;

  // [INTI]   Konstruktor (tanpa super.key karena tidak dibutuhkan).
  const _AngkaStatistik({required this.label, required this.angka});

  // [INTI]   Menggambar angka + label.
  @override
  Widget build(BuildContext context) {
    // [INTI]   Susun menurun: angka di atas, label di bawah.
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        // [INTI]   Angka besar dan tebal.
        // [SYNTAX] '$angka' = interpolasi; mengubah int menjadi String.
        Text(
          '$angka',
          style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
        ),
        // [INTI]   Label di bawah angka.
        Text(label),
      ],
    );
  }
}
