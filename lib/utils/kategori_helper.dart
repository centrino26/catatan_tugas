// =====================================================================
// GARIS BESAR:
// File ini berisi data & fungsi bantu soal KATEGORI tugas, termasuk
// contoh STRUKTUR DATA NON-LINEAR: Map<String, List<Tugas>>.
//
// DETAIL:
// - LINEAR (List): data berurutan satu baris, diakses lewat INDEX.
//     [tugas0, tugas1, tugas2]  -> list[0]
// - NON-LINEAR (Map bersarang): data berpasangan kunci-nilai, dan
//   nilainya berupa list lagi (bertingkat). Diakses lewat KUNCI.
//     {
//       'Kuliah'     : [laporan, kuis],
//       'Organisasi' : [rapat],
//       'Pribadi'    : [belanja],
//     }
//     -> map['Kuliah']      (level 1: ambil list milik kategori)
//     -> map['Kuliah']![0]  (level 2: ambil tugas pertama di list itu)
// =====================================================================

// [INTI]   Mengimpor model Tugas.
// [DETAIL] Dibutuhkan karena fungsi di bawah memakai tipe Tugas.
// [SYNTAX] '../' = naik satu folder (dari utils/ ke lib/).
import '../models/tugas.dart';

// [INTI]   Daftar pilihan kategori yang tersedia.
// [DETAIL] Dipakai di form Tambah Tugas untuk membuat ChoiceChip.
// [SYNTAX] const List<String> = list teks yang isinya tetap.
//          [ ... ] = literal List.
const List<String> daftarKategori = ['Kuliah', 'Pribadi', 'Organisasi'];

// [INTI]   Fungsi untuk MENGELOMPOKKAN tugas berdasarkan kategorinya.
// [DETAIL] Input : List<Tugas> (linear).
//          Output: Map<String, List<Tugas>> (non-linear).
//          Dipanggil di HomeScreen sebelum membuka KategoriScreen.
// [SYNTAX] TipeKembalian namaFungsi(TipeParameter namaParameter) { ... }
//          Map<K, V> = kumpulan pasangan kunci (K) dan nilai (V).
Map<String, List<Tugas>> kelompokkanPerKategori(List<Tugas> semuaTugas) {
  // [INTI]   Membuat Map kosong sebagai wadah hasil.
  // [DETAIL] Kuncinya nama kategori (String), nilainya list tugas.
  // [SYNTAX] {} = literal Map kosong. final = variabel tidak diganti
  //          (tapi isi Map-nya tetap boleh ditambah).
  final Map<String, List<Tugas>> hasil = {};

  // [INTI]   Menelusuri setiap tugas satu per satu.
  // [DETAIL] Perulangan berjalan sebanyak jumlah tugas di list.
  // [SYNTAX] for (final item in list) { ... } -> perulangan for-in.
  for (final tugas in semuaTugas) {
    // [INTI]   Jika kategori belum ada di Map, buatkan list kosong dulu.
    // [DETAIL] Misal tugas pertama berkategori 'Kuliah' -> dibuat
    //          hasil['Kuliah'] = []. Jika sudah ada, baris ini dilewati.
    // [SYNTAX] putIfAbsent(kunci, () => nilaiAwal) -> isi hanya jika kunci
    //          belum ada. () => [] = fungsi yang mengembalikan list kosong.
    hasil.putIfAbsent(tugas.kategori, () => []);

    // [INTI]   Memasukkan tugas ke list milik kategorinya.
    // [DETAIL] hasil['Kuliah'] menghasilkan List, lalu .add() menambah tugas.
    // [SYNTAX] map[kunci] = ambil nilai berdasarkan kunci.
    //          ! = null assertion, "saya yakin nilainya tidak null"
    //          (aman karena sudah dibuat oleh putIfAbsent di atas).
    hasil[tugas.kategori]!.add(tugas);
  }

  // [INTI]   Mengembalikan Map hasil pengelompokan.
  // [SYNTAX] return = keluarkan nilai dari fungsi.
  return hasil;
}
