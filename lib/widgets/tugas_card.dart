// =====================================================================
// GARIS BESAR:
// TugasCard = widget kartu untuk menampilkan SATU tugas (checkbox,
// judul, deskripsi, kategori, tombol hapus). Dipakai di ListView
// (layar sempit) dan GridView (layar lebar) pada HomeScreen.
//
// DETAIL (kriteria di file ini):
// - Kriteria 1: StatelessWidget buatan sendiri. Kartu tidak menyimpan
//   state; saat checkbox/hapus ditekan, kartu hanya MEMANGGIL fungsi
//   (callback) milik HomeScreen. HomeScreen-lah yang memanggil setState.
// - Kriteria 2: Row + Expanded + Column.
// - Kriteria 5: ternary, `if` di dalam list widget, interpolasi string.
// =====================================================================

// [INTI]   Mengimpor widget Material Flutter.
import 'package:flutter/material.dart';

// [INTI]   Mengimpor model Tugas.
import '../models/tugas.dart';

// [INTI]   Widget kartu tugas (StatelessWidget). (Kriteria 1)
class TugasCard extends StatelessWidget {
  // [INTI]   Data tugas yang ditampilkan di kartu ini.
  // [SYNTAX] final = tidak bisa diubah (ciri khas StatelessWidget).
  final Tugas tugas;

  // [INTI]   Fungsi yang dipanggil saat checkbox ditekan.
  // [DETAIL] Isinya dikirim dari HomeScreen (_toggleSelesai).
  // [SYNTAX] VoidCallback = tipe fungsi tanpa parameter & tanpa nilai kembali.
  final VoidCallback onToggle;

  // [INTI]   Fungsi yang dipanggil saat ikon hapus ditekan.
  final VoidCallback onHapus;

  // [INTI]   Fungsi yang dipanggil saat kartu disentuh.
  final VoidCallback onTap;

  // [INTI]   Konstruktor: semua data wajib dikirim dari luar.
  // [SYNTAX] required this.x = parameter wajib yang langsung mengisi field.
  const TugasCard({
    super.key,
    required this.tugas,
    required this.onToggle,
    required this.onHapus,
    required this.onTap,
  });

  // [INTI]   Menggambar kartu.
  @override
  Widget build(BuildContext context) {
    // [INTI]   Kartu dengan bayangan & sudut membulat.
    return Card(
      // [INTI]   Jarak atas-bawah antar kartu.
      // [SYNTAX] EdgeInsets.symmetric(vertical: n) = atas & bawah n px.
      margin: const EdgeInsets.symmetric(vertical: 4),
      // [INTI]   Efek sentuhan tidak keluar dari sudut kartu.
      clipBehavior: Clip.antiAlias,

      // [INTI]   Membuat kartu bisa disentuh (efek riak/ripple).
      child: InkWell(
        // [INTI]   Saat disentuh -> panggil onTap (buka BottomSheet di Home).
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 8),

          // [INTI]   ROW: susun mendatar [checkbox | teks | hapus]. (Kriteria 2)
          child: Row(
            children: [
              // [INTI]   Kotak centang.
              Checkbox(
                // [INTI]   Tercentang jika tugas selesai.
                value: tugas.selesai,
                // [INTI]   Saat ditekan -> panggil onToggle milik Home.
                // [SYNTAX] (_) = parameter (nilai baru) tidak dipakai.
                onChanged: (_) => onToggle(),
              ),

              // [INTI]   EXPANDED: bagian teks mengisi sisa lebar Row. (Kriteria 2)
              // [DETAIL] Tanpa Expanded, teks panjang bisa menyebabkan overflow.
              Expanded(
                // [INTI]   COLUMN: susun menurun [judul, deskripsi, kategori].
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  // [INTI]   Teks rata kiri.
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // [INTI]   Judul tugas.
                    Text(
                      tugas.judul,
                      // [INTI]   Maksimal 1 baris.
                      maxLines: 1,
                      // [INTI]   Jika kepanjangan, dipotong dengan "...".
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        // [INTI]   Huruf agak tebal.
                        fontWeight: FontWeight.w600,
                        // [INTI]   Dicoret jika selesai. (Kriteria 5: ternary)
                        decoration: tugas.selesai
                            ? TextDecoration.lineThrough
                            : TextDecoration.none,
                      ),
                    ),

                    // [INTI]   Deskripsi HANYA tampil jika tidak kosong.
                    // [DETAIL] (Kriteria 5: `if` di dalam list widget)
                    //          Jika kondisi false, widget Text ini tidak
                    //          dimasukkan ke children sama sekali.
                    // [SYNTAX] if (kondisi) widget  -> collection if.
                    if (tugas.deskripsi.isNotEmpty)
                      Text(
                        tugas.deskripsi,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        // [INTI]   Warna abu-abu.
                        style: const TextStyle(color: Colors.black54),
                      ),

                    // [INTI]   Jarak 4 piksel.
                    const SizedBox(height: 4),

                    // [INTI]   Kategori + status. (Kriteria 5: interpolasi + ternary)
                    // [SYNTAX] '${a} • ${b}' = gabungkan beberapa nilai ke teks.
                    Text(
                      '${tugas.kategori} • ${tugas.selesai ? 'Selesai' : 'Belum'}',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 12,
                        // [INTI]   Hijau jika selesai, oranye jika belum.
                        color: tugas.selesai ? Colors.green : Colors.orange,
                      ),
                    ),
                  ],
                ),
              ),

              // [INTI]   Tombol ikon hapus (tempat sampah merah).
              IconButton(
                tooltip: 'Hapus',
                icon: const Icon(Icons.delete_outline, color: Colors.red),
                // [INTI]   Saat ditekan -> panggil onHapus (AlertDialog di Home).
                onPressed: onHapus,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
