// =====================================================================
// GARIS BESAR:
// KategoriScreen = halaman yang menampilkan tugas DIKELOMPOKKAN per
// kategori. Datanya adalah STRUKTUR DATA NON-LINEAR
// Map<String, List<Tugas>> yang dikirim dari HomeScreen lewat arguments.
//
// DETAIL (kriteria di file ini):
// - Kriteria 1: StatelessWidget (hanya menampilkan, tidak mengubah data).
// - Kriteria 3: menerima data lewat arguments.
// - Kriteria 5: struktur data non-linear (Map bersarang) +
//               `for` dan `if` di dalam list widget + interpolasi string.
// =====================================================================

// [INTI]   Mengimpor widget Material Flutter.
import 'package:flutter/material.dart';

// [INTI]   Mengimpor model Tugas.
import '../models/tugas.dart';

// [INTI]   Halaman Kategori (StatelessWidget). (Kriteria 1)
// [DETAIL] Stateless karena hanya menampilkan Map yang dikirim, tidak
//          ada data yang berubah di halaman ini.
class KategoriScreen extends StatelessWidget {
  // [INTI]   Konstruktor.
  const KategoriScreen({super.key});

  // [INTI]   Menggambar halaman Kategori.
  @override
  Widget build(BuildContext context) {
    // [INTI]   MENERIMA DATA Map dari HomeScreen. (Kriteria 3)
    // [DETAIL] Data dikirim lewat arguments, lalu diubah tipenya (cast)
    //          menjadi Map<String, List<Tugas>>. Jika null -> Map kosong.
    // [SYNTAX] as Tipe? = cast. ?? {} = cadangan Map kosong.
    final Map<String, List<Tugas>> kelompok =
        (ModalRoute.of(context)?.settings.arguments
                as Map<String, List<Tugas>>?) ??
            {};

    // [INTI]   Kerangka halaman.
    return Scaffold(
      // [INTI]   Bilah judul (otomatis ada tombol back).
      appBar: AppBar(title: const Text('Tugas per Kategori')),

      // [INTI]   Jika Map kosong -> pesan; jika ada isi -> daftar kelompok.
      // [SYNTAX] ternary ? :
      body: kelompok.isEmpty
          ? const Center(child: Text('Belum ada tugas.'))
          // [INTI]   Daftar yang bisa digulir. (Kriteria 2: ListView)
          : ListView(
              padding: const EdgeInsets.all(12),
              children: [
                // [INTI]   LEVEL 1 Map: telusuri setiap kategori.
                // [DETAIL] entry.key   = nama kategori ('Kuliah', dst).
                //          entry.value = List<Tugas> milik kategori itu.
                // [SYNTAX] for di dalam list widget (collection for).
                //          map.entries = semua pasangan kunci-nilai.
                //          ...[ ] = spread, "tumpahkan" isi list ke sini.
                for (final entry in kelompok.entries) ...[
                  // [INTI]   Judul kelompok: nama kategori + jumlah tugas.
                  Padding(
                    padding: const EdgeInsets.fromLTRB(4, 12, 4, 4),
                    child: Text(
                      // [INTI]   Interpolasi string. (Kriteria 5)
                      // [SYNTAX] ${ekspresi} = sisipkan hasil ekspresi.
                      '${entry.key} (${entry.value.length} tugas)',
                      // [INTI]   Gaya teks judul, dibuat tebal.
                      // [SYNTAX] ?.copyWith(...) = salin gaya lalu ubah
                      //          sebagian (aman jika null).
                      style: Theme.of(context)
                          .textTheme
                          .titleMedium
                          ?.copyWith(fontWeight: FontWeight.bold),
                    ),
                  ),

                  // [INTI]   LEVEL 2: telusuri setiap tugas di list kategori.
                  // [DETAIL] Inilah bagian "bersarang" (non-linear):
                  //          perulangan di dalam perulangan.
                  for (final tugas in entry.value)
                    // [INTI]   Kartu untuk satu tugas.
                    Card(
                      // [INTI]   Baris daftar standar Material.
                      child: ListTile(
                        // [INTI]   Ikon di kiri: centang hijau / lingkaran kosong.
                        // [SYNTAX] ternary ? :
                        leading: Icon(
                          tugas.selesai
                              ? Icons.check_circle
                              : Icons.radio_button_unchecked,
                          // [INTI]   Hijau jika selesai; null = warna bawaan.
                          color: tugas.selesai ? Colors.green : null,
                        ),
                        // [INTI]   Judul tugas.
                        title: Text(tugas.judul),
                        // [INTI]   Deskripsi hanya ditampilkan jika tidak kosong.
                        // [SYNTAX] isNotEmpty = true jika teks ada isinya.
                        subtitle: tugas.deskripsi.isNotEmpty
                            ? Text(tugas.deskripsi)
                            : null,
                      ),
                    ),
                ],
              ],
            ),
    );
  }
}
