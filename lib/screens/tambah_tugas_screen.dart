// =====================================================================
// GARIS BESAR:
// TambahTugasScreen = halaman form untuk membuat tugas baru. Setelah
// disimpan, objek Tugas DIKEMBALIKAN ke HomeScreen dengan
// Navigator.pop(context, tugasBaru).
//
// DETAIL (kriteria di file ini):
// - Kriteria 1: StatefulWidget, TextEditingController, setState (chip).
// - Kriteria 3: menerima data kembali -> Navigator.pop(context, data).
// - Kriteria 4: validasi dengan Form + validator.
// - Kriteria 2: SingleChildScrollView agar tidak overflow.
// =====================================================================

// [INTI]   Mengimpor widget Material Flutter.
import 'package:flutter/material.dart';

// [INTI]   Mengimpor model Tugas dan daftar kategori.
import '../models/tugas.dart';
import '../utils/kategori_helper.dart';

// [INTI]   Bagian WIDGET dari TambahTugasScreen (StatefulWidget).
// [DETAIL] Stateful karena kategori yang dipilih bisa berubah.
class TambahTugasScreen extends StatefulWidget {
  const TambahTugasScreen({super.key});

  @override
  State<TambahTugasScreen> createState() => _TambahTugasScreenState();
}

// [INTI]   Bagian STATE dari TambahTugasScreen.
class _TambahTugasScreenState extends State<TambahTugasScreen> {
  // [INTI]   Kunci untuk mengakses Form.
  // [DETAIL] Dipakai untuk memanggil validate() pada semua field di form.
  // [SYNTAX] GlobalKey<FormState> = kunci yang menunjuk ke state Form.
  final _formKey = GlobalKey<FormState>();

  // [INTI]   Controller untuk field Judul. (Kriteria 1)
  final TextEditingController _judulController = TextEditingController();

  // [INTI]   Controller untuk field Deskripsi.
  final TextEditingController _deskripsiController = TextEditingController();

  // [INTI]   Kategori yang sedang dipilih.
  // [DETAIL] Awalnya kategori pertama ('Kuliah'). Berubah lewat setState.
  // [SYNTAX] list.first = item pertama list.
  String _kategoriTerpilih = daftarKategori.first;

  // [INTI]   Membersihkan controller saat halaman ditutup.
  @override
  void dispose() {
    _judulController.dispose();
    _deskripsiController.dispose();
    super.dispose();
  }

  // [INTI]   Dijalankan saat tombol "Simpan" ditekan.
  // [DETAIL] Validasi -> buat objek Tugas -> kirim balik ke Home.
  void _simpan() {
    // [INTI]   Jalankan validasi semua field; berhenti jika ada yang salah.
    // [DETAIL] validate() memanggil setiap `validator`. Jika ada yang
    //          mengembalikan pesan error, hasilnya false dan pesan merah
    //          muncul di bawah field. (Kriteria 4)
    // [SYNTAX] currentState! = state Form (yakin tidak null).
    //          !kondisi = NOT.
    if (!_formKey.currentState!.validate()) return;

    // [INTI]   Membuat objek Tugas baru dari isi form.
    final Tugas tugasBaru = Tugas(
      // [INTI]   ID unik dari waktu sekarang (milidetik).
      // [SYNTAX] DateTime.now() = waktu saat ini.
      //          .millisecondsSinceEpoch = milidetik sejak 1 Jan 1970.
      //          .toString() = ubah angka jadi teks.
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      // [INTI]   Judul diambil dari controller.
      judul: _judulController.text.trim(),
      // [INTI]   Deskripsi diambil dari controller.
      deskripsi: _deskripsiController.text.trim(),
      // [INTI]   Kategori dari chip yang dipilih.
      kategori: _kategoriTerpilih,
    );

    // [INTI]   Tutup halaman ini + KIRIM DATA BALIK ke Home. (Kriteria 3)
    // [DETAIL] Di HomeScreen, data ini diterima oleh
    //          `await Navigator.pushNamed(...)` di fungsi _bukaTambahTugas.
    // [SYNTAX] Navigator.pop(context, data)
    Navigator.pop(context, tugasBaru);
  }

  // [INTI]   Menggambar halaman form.
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // [INTI]   Bilah judul. Otomatis ada tombol back (←).
      appBar: AppBar(title: const Text('Tambah Tugas')),

      body: SafeArea(
        // [INTI]   Form bisa digulir. (Kriteria 2: anti overflow)
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Center(
            // [INTI]   Lebar form maksimal 600 px (rapi di layar lebar).
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 600),

              // [INTI]   Widget Form pembungkus semua field.
              // [DETAIL] Diberi key supaya bisa divalidasi sekaligus.
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    // [INTI]   FIELD JUDUL dengan validasi.
                    // [DETAIL] TextFormField = TextField yang punya validator.
                    TextFormField(
                      controller: _judulController,
                      decoration: const InputDecoration(
                        labelText: 'Judul tugas',
                        prefixIcon: Icon(Icons.title),
                        border: OutlineInputBorder(),
                      ),
                      // [INTI]   Aturan validasi judul. (Kriteria 4)
                      // [DETAIL] Kembalikan String = pesan error.
                      //          Kembalikan null = input valid.
                      // [SYNTAX] (value) { ... } = fungsi dengan parameter
                      //          value (isi field, bertipe String?).
                      validator: (value) {
                        // [INTI]   Ambil teks; jika null jadikan ''.
                        // [SYNTAX] ?. = akses aman. ?? '' = nilai cadangan.
                        final String teks = value?.trim() ?? '';
                        // [INTI]   Error jika kosong.
                        if (teks.isEmpty) return 'Judul tidak boleh kosong';
                        // [INTI]   Error jika kurang dari 3 huruf.
                        // [SYNTAX] < = operator perbandingan.
                        if (teks.length < 3) return 'Judul minimal 3 karakter';
                        // [INTI]   Valid.
                        return null;
                      },
                    ),

                    const SizedBox(height: 16),

                    // [INTI]   FIELD DESKRIPSI (opsional, tanpa validator).
                    TextFormField(
                      controller: _deskripsiController,
                      // [INTI]   Kotak setinggi 3 baris.
                      maxLines: 3,
                      decoration: const InputDecoration(
                        labelText: 'Deskripsi (opsional)',
                        // [INTI]   Label sejajar di atas untuk kotak multi-baris.
                        alignLabelWithHint: true,
                        border: OutlineInputBorder(),
                      ),
                    ),

                    const SizedBox(height: 16),

                    // [INTI]   Label "Kategori".
                    const Text('Kategori'),
                    const SizedBox(height: 8),

                    // [INTI]   Deretan chip pilihan kategori.
                    // [DETAIL] Wrap mirip Row, tapi otomatis pindah baris
                    //          jika tidak muat (mencegah overflow ke samping).
                    Wrap(
                      // [INTI]   Jarak antar chip.
                      spacing: 8,
                      // [INTI]   Ubah setiap nama kategori menjadi ChoiceChip.
                      // [SYNTAX] list.map((x) => widget).toList()
                      //          = ubah setiap item list jadi widget.
                      children: daftarKategori
                          .map(
                            (kategori) => ChoiceChip(
                              // [INTI]   Teks chip.
                              label: Text(kategori),
                              // [INTI]   Chip aktif jika sama dengan pilihan.
                              // [SYNTAX] == = operator perbandingan.
                              selected: _kategoriTerpilih == kategori,
                              // [INTI]   Ditekan -> ganti pilihan + gambar ulang.
                              // [DETAIL] (Kriteria 1: setState)
                              // [SYNTAX] (_) = parameter yang tidak dipakai.
                              onSelected: (_) =>
                                  setState(() => _kategoriTerpilih = kategori),
                            ),
                          )
                          .toList(),
                    ),

                    const SizedBox(height: 24),

                    // [INTI]   Tombol Simpan -> jalankan _simpan.
                    FilledButton.icon(
                      onPressed: _simpan,
                      icon: const Icon(Icons.save),
                      label: const Text('Simpan'),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
