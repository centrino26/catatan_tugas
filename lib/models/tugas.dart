// =====================================================================
// GARIS BESAR:
// File ini berisi MODEL DATA "Tugas", yaitu cetakan (blueprint) untuk
// satu item tugas. Data utama aplikasi disimpan sebagai List<Tugas>
// (struktur data linear) di home_screen.dart.
//
// DETAIL:
// - Model = class biasa yang hanya menyimpan data (tidak ada tampilan).
// - Kriteria 5: "data utama disimpan dalam List objek model buatan
//   sendiri" -> model buatan sendiri itu adalah class Tugas ini.
// =====================================================================

// [INTI]   Mendefinisikan class Tugas.
// [DETAIL] Setiap objek Tugas mewakili satu tugas di aplikasi.
// [SYNTAX] class NamaClass { ... } -> membuat tipe data baru.
class Tugas {
  // [INTI]   Penanda unik setiap tugas.
  // [DETAIL] Dibuat dari waktu sekarang (milidetik) saat tugas ditambah.
  // [SYNTAX] final = nilainya hanya bisa diisi sekali, tidak bisa diubah.
  //          String = tipe data teks.
  final String id;

  // [INTI]   Judul / nama tugas (wajib diisi di form).
  final String judul;

  // [INTI]   Keterangan tambahan tugas.
  // [DETAIL] Boleh kosong (''), tapi tidak null.
  final String deskripsi;

  // [INTI]   Kategori tugas: 'Kuliah', 'Pribadi', atau 'Organisasi'.
  // [DETAIL] Dipakai untuk mengelompokkan tugas ke Map<String, List<Tugas>>.
  final String kategori;

  // [INTI]   Status apakah tugas sudah selesai.
  // [DETAIL] SENGAJA tidak final, karena nilainya diubah saat checkbox
  //          dicentang (lewat setState di HomeScreen).
  // [SYNTAX] bool = tipe data true/false.
  bool selesai;

  // [INTI]   Konstruktor untuk membuat objek Tugas.
  // [DETAIL] Contoh pemakaian:
  //          Tugas(id: '1', judul: 'Belajar', deskripsi: '', kategori: 'Kuliah')
  // [SYNTAX] {} = named parameter.
  //          required = parameter wajib diisi.
  //          this.id = langsung mengisi field id dari parameter.
  //          this.selesai = false -> nilai bawaan jika tidak diisi.
  Tugas({
    required this.id,
    required this.judul,
    required this.deskripsi,
    required this.kategori,
    this.selesai = false,
  });
}
