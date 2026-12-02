// =====================================================================
// GARIS BESAR:
// HomeScreen = halaman utama. Menampilkan DAFTAR TUGAS dan semua aksi
// penting: tambah, hapus, tandai selesai, lihat detail, lihat per
// kategori, dan logout. File ini memenuhi paling banyak kriteria.
//
// DETAIL (kriteria di file ini):
// - Kriteria 1: StatefulWidget + setState (tambah, hapus, centang, BATAL).
// - Kriteria 2: Column + Expanded, ListView.builder / GridView.builder,
//               LayoutBuilder (lebar < 600 = list, >= 600 = grid).
// - Kriteria 3: terima data dari Login (arguments), terima data balik
//               dari TambahTugas (Navigator.pop), kirim Map ke Kategori,
//               pushReplacementNamed saat logout.
// - Kriteria 4: AlertDialog (hapus & logout), SnackBar (tambah & hapus
//               dengan aksi BATAL), BottomSheet (detail tugas).
// - Kriteria 5: List<Tugas> (linear) yang bisa ditambah/dihapus,
//               diubah ke Map<String, List<Tugas>> (non-linear),
//               operator, ternary, interpolasi string.
// =====================================================================

// [INTI]   Mengimpor library matematika Dart.
// [DETAIL] Dibutuhkan untuk fungsi min() saat mengembalikan tugas (BATAL).
import 'dart:math';

// [INTI]   Mengimpor widget Material Flutter.
import 'package:flutter/material.dart';

// [INTI]   Mengimpor model, utils, dan widget buatan sendiri. (Modular)
import '../models/tugas.dart';
import '../utils/app_routes.dart';
import '../utils/kategori_helper.dart';
import '../widgets/statistik_header.dart';
import '../widgets/tugas_card.dart';

// [INTI]   Bagian WIDGET dari HomeScreen (StatefulWidget). (Kriteria 1)
// [DETAIL] Stateful karena daftar tugas bisa berubah.
class HomeScreen extends StatefulWidget {
  // [INTI]   Konstruktor.
  const HomeScreen({super.key});

  // [INTI]   Membuat objek State.
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

// [INTI]   Bagian STATE dari HomeScreen (data + semua aksi + tampilan).
class _HomeScreenState extends State<HomeScreen> {
  // [INTI]   DATA UTAMA aplikasi = STRUKTUR DATA LINEAR. (Kriteria 5)
  // [DETAIL] List berisi objek Tugas, tersusun berurutan:
  //          index 0, 1, 2, 3. Diisi 4 data contoh (dummy) agar layar
  //          tidak kosong saat pertama dibuka.
  // [SYNTAX] List<Tugas> = list yang isinya hanya objek Tugas.
  //          [ ... ] = literal List.
  final List<Tugas> _daftarTugas = [
    // [INTI]   Tugas contoh index 0.
    // [SYNTAX] Tugas(...) = memanggil konstruktor model Tugas.
    Tugas(
      id: '1',
      judul: 'Kerjakan laporan praktikum',
      deskripsi: 'Bab 1 sampai Bab 3',
      kategori: 'Kuliah',
    ),
    // [INTI]   Tugas contoh index 1 (sudah selesai).
    Tugas(
      id: '2',
      judul: 'Rapat himpunan',
      deskripsi: 'Jam 4 sore di sekretariat',
      kategori: 'Organisasi',
      selesai: true,
    ),
    // [INTI]   Tugas contoh index 2.
    Tugas(
      id: '3',
      judul: 'Belanja bulanan',
      deskripsi: 'Beras, telur, sabun',
      kategori: 'Pribadi',
    ),
    // [INTI]   Tugas contoh index 3 (tanpa deskripsi).
    // [DETAIL] Dipakai untuk menunjukkan `if` di dalam list widget
    //          (deskripsi tidak ditampilkan di kartu).
    Tugas(
      id: '4',
      judul: 'Belajar untuk kuis',
      deskripsi: '',
      kategori: 'Kuliah',
    ),
  ];

  // =================================================================
  // AKSI 1: TANDAI SELESAI / BELUM
  // =================================================================

  // [INTI]   Mengubah status selesai sebuah tugas. (Kriteria 1: setState)
  // [DETAIL] Dipanggil saat checkbox di kartu ditekan atau tombol di
  //          BottomSheet ditekan.
  // [SYNTAX] (Tugas tugas) = parameter bertipe Tugas.
  void _toggleSelesai(Tugas tugas) {
    // [INTI]   Ubah data lalu gambar ulang layar.
    // [DETAIL] Setelah ini judul jadi tercoret dan angka statistik berubah.
    setState(() {
      // [INTI]   Membalik nilai: true -> false, false -> true.
      // [SYNTAX] ! = operator logika NOT.
      tugas.selesai = !tugas.selesai;
    });
  }

  // =================================================================
  // AKSI 2: TAMBAH TUGAS (menerima data balik dari screen tujuan)
  // =================================================================

  // [INTI]   Membuka TambahTugasScreen lalu menerima tugas baru darinya.
  // [DETAIL] (Kriteria 3) TambahTugasScreen mengirim data balik dengan
  //          Navigator.pop(context, tugasBaru). Di sini data itu ditunggu
  //          dengan await.
  // [SYNTAX] Future<void> = fungsi asinkron (hasilnya datang nanti).
  //          async = menandai fungsi boleh memakai await.
  Future<void> _bukaTambahTugas() async {
    // [INTI]   Buka halaman Tambah dan TUNGGU sampai halaman itu ditutup.
    // [DETAIL] Nilai yang dikirim lewat Navigator.pop masuk ke `hasil`.
    //          Tidak ditulis pushNamed<Tugas> karena route dari `routes:`
    //          di main.dart bertipe dynamic (bisa menyebabkan error tipe).
    // [SYNTAX] await = tunggu Future selesai. Object? = tipe apa saja,
    //          boleh null.
    final Object? hasil =
        await Navigator.pushNamed(context, AppRoutes.tambah);

    // [INTI]   Berhenti jika tidak ada tugas yang dikirim balik.
    // [DETAIL] Jika user menekan back tanpa menyimpan, hasil = null.
    //          mounted dicek karena setelah await screen bisa saja sudah
    //          ditutup.
    // [SYNTAX] is! = "bukan bertipe". || = ATAU.
    //          Setelah baris ini Dart tahu `hasil` pasti bertipe Tugas
    //          (type promotion), jadi hasil.judul bisa dipakai.
    if (hasil is! Tugas || !mounted) return;

    // [INTI]   Tambahkan tugas baru ke List lalu gambar ulang. (Kriteria 1 & 5)
    setState(() {
      // [INTI]   Menambah objek ke akhir List.
      // [SYNTAX] list.add(item) = tambah item di posisi paling akhir.
      _daftarTugas.add(hasil);
    });

    // [INTI]   SnackBar konfirmasi. (Kriteria 4: SnackBar kejadian 2)
    ScaffoldMessenger.of(context).showSnackBar(
      // [SYNTAX] ${hasil.judul} = interpolasi untuk ekspresi (pakai kurung
      //          kurawal karena ada titik).
      SnackBar(content: Text('Tugas "${hasil.judul}" berhasil ditambahkan')),
    );
  }

  // =================================================================
  // AKSI 3: HAPUS TUGAS (AlertDialog + SnackBar dengan aksi BATAL)
  // =================================================================

  // [INTI]   Konfirmasi hapus, hapus tugas, lalu beri pilihan BATAL.
  Future<void> _konfirmasiHapus(Tugas tugas) async {
    // [INTI]   Menampilkan AlertDialog dan menunggu jawaban user. (Kriteria 4)
    // [DETAIL] Dialog mengembalikan true (Hapus) atau false (Batal).
    //          Jika user menekan di luar dialog, nilainya null.
    // [SYNTAX] showDialog<bool> = dialog yang mengembalikan bool.
    //          bool? = boleh null.
    final bool? yakin = await showDialog<bool>(
      context: context,
      // [INTI]   Fungsi pembuat isi dialog.
      // [SYNTAX] (ctx) => ... ; ctx = context milik dialog.
      builder: (ctx) => AlertDialog(
        // [INTI]   Judul dialog.
        title: const Text('Hapus Tugas?'),
        // [INTI]   Isi pesan, memakai interpolasi string.
        content: Text('Tugas "${tugas.judul}" akan dihapus.'),
        // [INTI]   Tombol-tombol di bawah dialog.
        actions: [
          // [INTI]   Tombol Batal -> tutup dialog dan kirim false.
          // [SYNTAX] Navigator.pop(context, nilai) = tutup + kirim nilai.
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Batal'),
          ),
          // [INTI]   Tombol Hapus -> tutup dialog dan kirim true.
          FilledButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Hapus'),
          ),
        ],
      ),
    );

    // [INTI]   Lanjut hanya jika user menekan "Hapus".
    // [SYNTAX] != true -> mencakup false DAN null.
    if (yakin != true || !mounted) return;

    // [INTI]   Simpan posisi tugas sebelum dihapus.
    // [DETAIL] Dipakai untuk mengembalikan tugas ke posisi semula
    //          jika tombol BATAL ditekan.
    // [SYNTAX] list.indexOf(item) = cari index item di list.
    final int indexLama = _daftarTugas.indexOf(tugas);

    // [INTI]   Hapus tugas dari List lalu gambar ulang. (Kriteria 1 & 5)
    setState(() {
      // [SYNTAX] list.removeAt(index) = hapus item pada index tertentu.
      _daftarTugas.removeAt(indexLama);
    });

    // [INTI]   Tutup SnackBar yang sedang tampil (jika ada).
    // [DETAIL] Supaya SnackBar tidak antre jika user menghapus berkali-kali.
    ScaffoldMessenger.of(context).hideCurrentSnackBar();

    // [INTI]   SnackBar DENGAN AKSI "BATAL". (Kriteria 4)
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        // [INTI]   Pesan SnackBar.
        content: Text('"${tugas.judul}" dihapus'),
        // [INTI]   Tombol aksi di kanan SnackBar.
        // [SYNTAX] SnackBarAction(label: teks, onPressed: fungsi)
        action: SnackBarAction(
          label: 'BATAL',
          // [INTI]   Saat BATAL ditekan: kembalikan tugas ke List.
          onPressed: () {
            setState(() {
              // [INTI]   Sisipkan tugas kembali di posisi lamanya.
              // [DETAIL] min() memastikan index tidak melebihi panjang
              //          list (jaga-jaga jika ada tugas lain terhapus).
              // [SYNTAX] list.insert(index, item) = sisipkan di index.
              //          min(a, b) = nilai terkecil dari a dan b.
              _daftarTugas.insert(min(indexLama, _daftarTugas.length), tugas);
            });
          },
        ),
      ),
    );
  }

  // =================================================================
  // AKSI 4: DETAIL TUGAS (BottomSheet)
  // =================================================================

  // [INTI]   Menampilkan detail tugas di panel bawah. (Kriteria 4: BottomSheet)
  // [DETAIL] Dipanggil saat kartu tugas disentuh.
  void _tampilkanDetail(Tugas tugas) {
    // [INTI]   Memunculkan panel dari bawah layar.
    // [SYNTAX] showModalBottomSheet(context: ..., builder: ...)
    showModalBottomSheet(
      context: context,
      // [INTI]   Menampilkan garis kecil (pegangan) di atas panel.
      showDragHandle: true,
      // [INTI]   Isi panel.
      builder: (ctx) => SafeArea(
        // [INTI]   Isi bisa digulir (anti overflow saat landscape).
        child: SingleChildScrollView(
          // [SYNTAX] EdgeInsets.fromLTRB(kiri, atas, kanan, bawah)
          padding: const EdgeInsets.fromLTRB(24, 0, 24, 24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            // [INTI]   Teks rata kiri.
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // [INTI]   Judul tugas dengan gaya teks besar.
              Text(tugas.judul, style: Theme.of(ctx).textTheme.titleLarge),
              const SizedBox(height: 8),

              // [INTI]   Kategori tugas. (Kriteria 5: interpolasi string)
              Text('Kategori : ${tugas.kategori}'),

              // [INTI]   Status tugas. (Kriteria 5: ternary di dalam interpolasi)
              Text('Status   : ${tugas.selesai ? 'Selesai' : 'Belum selesai'}'),
              const SizedBox(height: 8),

              // [INTI]   Deskripsi, atau teks pengganti jika kosong.
              // [SYNTAX] kondisi ? A : B
              Text(
                tugas.deskripsi.isEmpty
                    ? '(Tidak ada deskripsi)'
                    : tugas.deskripsi,
              ),
              const SizedBox(height: 16),

              // [INTI]   Tombol selebar panel.
              // [SYNTAX] double.infinity = selebar mungkin.
              SizedBox(
                width: double.infinity,
                child: FilledButton.icon(
                  // [INTI]   Saat ditekan: tutup panel lalu ubah status.
                  onPressed: () {
                    Navigator.pop(ctx); // tutup bottom sheet
                    _toggleSelesai(tugas);
                  },
                  icon: const Icon(Icons.check),
                  // [INTI]   Teks tombol berubah sesuai status (ternary).
                  label: Text(
                    tugas.selesai ? 'Tandai belum selesai' : 'Tandai selesai',
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // =================================================================
  // AKSI 5: LIHAT PER KATEGORI (List -> Map, kirim lewat arguments)
  // =================================================================

  // [INTI]   Mengelompokkan tugas lalu membuka KategoriScreen.
  // [DETAIL] (Kriteria 5) List (linear) diubah menjadi
  //          Map<String, List<Tugas>> (non-linear).
  //          (Kriteria 3) Map tersebut DIKIRIM lewat arguments.
  void _bukaKategori() {
    // [INTI]   Ubah List menjadi Map per kategori.
    // [DETAIL] Fungsi kelompokkanPerKategori ada di utils/kategori_helper.dart.
    final Map<String, List<Tugas>> kelompok =
        kelompokkanPerKategori(_daftarTugas);

    // [INTI]   Buka KategoriScreen sambil mengirim Map.
    // [SYNTAX] pushNamed(context, route, arguments: data) -> kirim data.
    Navigator.pushNamed(context, AppRoutes.kategori, arguments: kelompok);
  }

  // =================================================================
  // AKSI 6: LOGOUT (AlertDialog + pushReplacementNamed)
  // =================================================================

  // [INTI]   Konfirmasi logout lalu kembali ke Login.
  Future<void> _konfirmasiLogout() async {
    // [INTI]   AlertDialog konfirmasi logout. (Kriteria 4)
    final bool? yakin = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Logout'),
        content: const Text('Yakin ingin keluar dari aplikasi?'),
        actions: [
          // [INTI]   Tombol Tidak -> kirim false.
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Tidak'),
          ),
          // [INTI]   Tombol Ya -> kirim true.
          FilledButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Ya, Logout'),
          ),
        ],
      ),
    );

    // [INTI]   Jika user yakin, pindah ke Login.
    // [SYNTAX] == = sama dengan. && = operator logika DAN.
    if (yakin == true && mounted) {
      // [INTI]   Ganti Home dengan Login. (Kriteria 3: pushReplacementNamed)
      // [DETAIL] Home dibuang -> setelah logout tidak bisa back ke Home.
      Navigator.pushReplacementNamed(context, AppRoutes.login);
    }
  }

  // =================================================================
  // TAMPILAN LIST & GRID (Kriteria 2)
  // =================================================================

  // [INTI]   Tampilan LIST 1 kolom untuk layar sempit (< 600 px).
  // [DETAIL] ListView.builder hanya membuat item yang terlihat di layar,
  //          jadi hemat memori walau datanya banyak.
  // [SYNTAX] Widget _namaFungsi() -> fungsi yang mengembalikan widget.
  Widget _buildList() {
    return ListView.builder(
      // [INTI]   Jarak tepi. Bawah 88 px agar item terakhir tidak
      //          tertutup tombol + Tambah (FAB).
      padding: const EdgeInsets.fromLTRB(12, 0, 12, 88),
      // [INTI]   Jumlah item = panjang List.
      // [SYNTAX] list.length = jumlah isi list.
      itemCount: _daftarTugas.length,
      // [INTI]   Fungsi pembuat satu item berdasarkan index.
      // [SYNTAX] (context, index) => widget ; list[index] = ambil item.
      itemBuilder: (context, index) => _buildKartu(_daftarTugas[index]),
    );
  }

  // [INTI]   Tampilan GRID untuk layar lebar (>= 600 px).
  // [SYNTAX] double lebar = parameter lebar layar (bilangan desimal).
  Widget _buildGrid(double lebar) {
    return GridView.builder(
      padding: const EdgeInsets.fromLTRB(12, 0, 12, 88),
      // [INTI]   Aturan susunan grid.
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        // [INTI]   Jumlah kolom: 3 jika lebar >= 900, selain itu 2.
        // [SYNTAX] >= = lebih dari atau sama dengan; ternary ? :
        crossAxisCount: lebar >= 900 ? 3 : 2,
        // [INTI]   Tinggi tetap tiap kotak grid (110 px).
        // [DETAIL] Mencegah isi kartu kepotong / overflow.
        mainAxisExtent: 110,
        // [INTI]   Jarak antar kolom.
        crossAxisSpacing: 8,
      ),
      itemCount: _daftarTugas.length,
      itemBuilder: (context, index) => _buildKartu(_daftarTugas[index]),
    );
  }

  // [INTI]   Membuat satu kartu tugas.
  // [DETAIL] Dipakai oleh list MAUPUN grid. Fungsi-fungsi aksi dikirim
  //          ke TugasCard sebagai callback, karena TugasCard Stateless
  //          dan tidak bisa memanggil setState sendiri.
  Widget _buildKartu(Tugas tugas) {
    return TugasCard(
      tugas: tugas,
      // [SYNTAX] () => fungsi(x) = callback yang memanggil fungsi lain.
      onToggle: () => _toggleSelesai(tugas),
      onHapus: () => _konfirmasiHapus(tugas),
      onTap: () => _tampilkanDetail(tugas),
    );
  }

  // =================================================================
  // BUILD: menggambar seluruh halaman Home
  // =================================================================
  @override
  Widget build(BuildContext context) {
    // [INTI]   MENERIMA DATA nama dari LoginScreen. (Kriteria 3)
    // [DETAIL] Login mengirim lewat arguments: nama. Di sini diambil dari
    //          pengaturan route yang sedang aktif.
    // [SYNTAX] ModalRoute.of(context) = route halaman ini.
    //          ?. = akses aman jika null.
    //          as String? = ubah tipe (cast) ke String yang boleh null.
    //          ?? 'Pengguna' = nilai cadangan jika hasilnya null.
    final String namaUser =
        (ModalRoute.of(context)?.settings.arguments as String?) ?? 'Pengguna';

    // [INTI]   Menghitung jumlah tugas yang sudah selesai.
    // [SYNTAX] where((t) => kondisi) = saring item yang memenuhi kondisi.
    //          .length = hitung jumlahnya.
    final int jumlahSelesai = _daftarTugas.where((t) => t.selesai).length;

    // [INTI]   Kerangka halaman.
    return Scaffold(
      // [INTI]   Bilah judul di atas.
      appBar: AppBar(
        // [INTI]   Judul berisi nama user. (Kriteria 5: interpolasi string)
        title: Text('Halo, $namaUser'),
        // [INTI]   Tombol-tombol di kanan AppBar.
        actions: [
          // [INTI]   Tombol menuju halaman Kategori.
          IconButton(
            // [INTI]   Teks yang muncul saat tombol ditekan lama.
            tooltip: 'Lihat per kategori',
            icon: const Icon(Icons.category),
            onPressed: _bukaKategori,
          ),
          // [INTI]   Tombol logout.
          IconButton(
            tooltip: 'Logout',
            icon: const Icon(Icons.logout),
            onPressed: _konfirmasiLogout,
          ),
        ],
      ),

      // [INTI]   Isi halaman: statistik di atas, daftar tugas di bawah.
      // [DETAIL] (Kriteria 2: Column)
      body: Column(
        children: [
          // [INTI]   Kotak statistik (widget Stateless buatan sendiri).
          // [DETAIL] Angka dikirim lewat konstruktor. Saat setState
          //          dipanggil, header dibuat ulang dengan angka baru.
          StatistikHeader(total: _daftarTugas.length, selesai: jumlahSelesai),

          // [INTI]   Daftar tugas mengisi SISA tinggi layar. (Kriteria 2: Expanded)
          // [DETAIL] Tanpa Expanded, ListView di dalam Column tidak tahu
          //          tingginya dan akan error.
          Expanded(
            // [INTI]   Jika list kosong -> pesan; jika ada -> list/grid.
            // [SYNTAX] kondisi ? widgetA : widgetB (ternary untuk widget).
            child: _daftarTugas.isEmpty
                ? const Center(child: Text('Belum ada tugas. Tekan + Tambah.'))
                // [INTI]   ADAPTIVE LAYOUT. (Kriteria 2: LayoutBuilder)
                // [DETAIL] LayoutBuilder memberi `constraints` yang berisi
                //          ukuran ruang yang tersedia untuk widget ini.
                : LayoutBuilder(
                    builder: (context, constraints) {
                      // [INTI]   Lebar < 600 px (HP portrait) -> LIST.
                      // [SYNTAX] constraints.maxWidth = lebar maksimal.
                      if (constraints.maxWidth < 600) {
                        return _buildList();
                      }
                      // [INTI]   Lebar >= 600 px (landscape/tablet) -> GRID.
                      return _buildGrid(constraints.maxWidth);
                    },
                  ),
          ),
        ],
      ),

      // [INTI]   Tombol bulat "+ Tambah" di kanan bawah.
      // [DETAIL] Ditekan -> buka halaman Tambah Tugas.
      // [SYNTAX] FloatingActionButton.extended = FAB dengan ikon + teks.
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _bukaTambahTugas,
        icon: const Icon(Icons.add),
        label: const Text('Tambah'),
      ),
    );
  }
}
