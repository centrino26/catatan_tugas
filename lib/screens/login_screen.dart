// =====================================================================
// GARIS BESAR:
// LoginScreen = halaman masuk. User mengisi Nama & Password, lalu nama
// DIKIRIM ke HomeScreen lewat `arguments` dan ditampilkan di AppBar.
//
// DETAIL (kriteria di file ini):
// - Kriteria 1: TextField + TextEditingController, datanya dipakai.
// - Kriteria 1: setState untuk pesan error & tombol lihat password.
// - Kriteria 3: kirim data lewat arguments + pushReplacementNamed.
// - Kriteria 4: validasi input (errorText) + SnackBar kejadian ke-1.
// - Kriteria 5: operator perbandingan (<), logika (||), ternary, interpolasi.
// =====================================================================

// [INTI]   Mengimpor widget Material Flutter.
import 'package:flutter/material.dart';

// [INTI]   Mengimpor nama-nama route.
import '../utils/app_routes.dart';

// [INTI]   Bagian WIDGET dari LoginScreen (StatefulWidget).
// [DETAIL] Stateful karena pesan error & mode password bisa berubah.
class LoginScreen extends StatefulWidget {
  // [INTI]   Konstruktor.
  const LoginScreen({super.key});

  // [INTI]   Membuat objek State.
  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

// [INTI]   Bagian STATE dari LoginScreen (data + tampilan).
class _LoginScreenState extends State<LoginScreen> {
  // [INTI]   Controller untuk TextField Nama. (Kriteria 1)
  // [DETAIL] Controller = "remote" untuk membaca/mengubah isi TextField.
  //          Isinya dibaca dengan _namaController.text.
  // [SYNTAX] final = variabel tidak diganti dengan controller lain.
  final TextEditingController _namaController = TextEditingController();

  // [INTI]   Controller untuk TextField Password.
  final TextEditingController _passwordController = TextEditingController();

  // [INTI]   Pesan error untuk field Nama.
  // [DETAIL] null = tidak ada error (pesan tidak ditampilkan).
  // [SYNTAX] String? = String yang boleh null.
  String? _errorNama;

  // [INTI]   Pesan error untuk field Password.
  String? _errorPassword;

  // [INTI]   Status apakah password disembunyikan (titik-titik).
  // [DETAIL] true = disembunyikan. Diubah oleh tombol ikon mata.
  bool _sembunyikanPassword = true;

  // [INTI]   Membersihkan controller saat screen ditutup.
  // [DETAIL] Controller memakai memori; jika tidak di-dispose bisa
  //          terjadi kebocoran memori (memory leak).
  @override
  void dispose() {
    _namaController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  // [INTI]   Fungsi yang dijalankan saat tombol "Masuk" ditekan.
  // [DETAIL] Isinya: baca input -> validasi -> SnackBar -> pindah ke Home.
  // [SYNTAX] void _namaFungsi() -> fungsi private tanpa nilai kembali.
  void _login() {
    // [INTI]   Mengambil teks nama dari TextField.
    // [DETAIL] trim() membuang spasi di awal & akhir, jadi input berisi
    //          spasi saja tetap dianggap kosong.
    // [SYNTAX] controller.text = isi TextField saat ini.
    final String nama = _namaController.text.trim();

    // [INTI]   Mengambil teks password dari TextField.
    final String password = _passwordController.text;

    // [INTI]   Validasi input + perbarui tampilan. (Kriteria 1 & 4)
    // [DETAIL] Nilai error diubah DI DALAM setState, sehingga build()
    //          dijalankan ulang dan pesan error muncul di bawah field.
    // [SYNTAX] setState(() { ... }) -> ubah data lalu gambar ulang layar.
    setState(() {
      // [INTI]   Jika nama kosong -> isi pesan error, jika tidak -> null.
      // [SYNTAX] kondisi ? nilaiJikaBenar : nilaiJikaSalah -> ternary.
      //          isEmpty = true jika teks kosong.
      _errorNama = nama.isEmpty ? 'Nama tidak boleh kosong' : null;

      // [INTI]   Cek password kosong.
      // [SYNTAX] if (kondisi) { ... } else if { ... } else { ... }
      if (password.isEmpty) {
        _errorPassword = 'Password tidak boleh kosong';
      }
      // [INTI]   Cek password kurang dari 6 karakter.
      // [SYNTAX] .length = jumlah karakter. < = operator perbandingan.
      else if (password.length < 6) {
        _errorPassword = 'Password minimal 6 karakter';
      }
      // [INTI]   Password valid -> hapus pesan error.
      else {
        _errorPassword = null;
      }
    });

    // [INTI]   Berhenti jika masih ada error.
    // [DETAIL] Jika nama ATAU password error, fungsi tidak dilanjutkan.
    // [SYNTAX] != = tidak sama dengan. || = operator logika ATAU.
    //          return; = keluar dari fungsi.
    if (_errorNama != null || _errorPassword != null) return;

    // [INTI]   Menampilkan SnackBar sapaan. (Kriteria 4: SnackBar kejadian 1)
    // [DETAIL] ScaffoldMessenger mengatur SnackBar. Karena ada di level
    //          MaterialApp, SnackBar tetap tampil walau pindah halaman.
    // [SYNTAX] ScaffoldMessenger.of(context).showSnackBar(SnackBar(...))
    ScaffoldMessenger.of(context).showSnackBar(
      // [INTI]   Isi SnackBar.
      // [SYNTAX] '$nama' = INTERPOLASI STRING, diganti isi variabel nama.
      SnackBar(content: Text('Selamat datang, $nama!')),
    );

    // [INTI]   Pindah ke Home + KIRIM DATA nama. (Kriteria 3)
    // [DETAIL] arguments: nama -> nama dikirim ke HomeScreen.
    //          pushReplacementNamed -> Login DIBUANG, user tidak bisa
    //          kembali ke Login dengan tombol back setelah login.
    Navigator.pushReplacementNamed(context, AppRoutes.home, arguments: nama);
  }

  // [INTI]   Menggambar tampilan halaman Login.
  @override
  Widget build(BuildContext context) {
    // [INTI]   Kerangka halaman.
    return Scaffold(
      // [INTI]   SafeArea menjaga isi tidak tertutup notch/status bar.
      body: SafeArea(
        // [INTI]   Meletakkan form di tengah layar.
        child: Center(
          // [INTI]   Membuat form bisa digulir. (Kriteria 2: anti overflow)
          // [DETAIL] Saat landscape / keyboard muncul, tinggi layar
          //          berkurang. Tanpa scroll akan muncul garis kuning-hitam.
          child: SingleChildScrollView(
            // [INTI]   Jarak 24 piksel di semua sisi.
            // [SYNTAX] EdgeInsets.all(n) = padding sama di 4 sisi.
            padding: const EdgeInsets.all(24),

            // [INTI]   Membatasi lebar maksimal form 400 piksel.
            // [DETAIL] Supaya di tablet / layar lebar form tidak melebar
            //          memenuhi layar (tetap rapi).
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 400),

              // [INTI]   Menyusun isi form dari atas ke bawah.
              child: Column(
                // [INTI]   Tinggi secukupnya.
                mainAxisSize: MainAxisSize.min,

                // [INTI]   Anak-anak Column melebar penuh ke samping.
                // [SYNTAX] CrossAxisAlignment.stretch = tarik selebar mungkin.
                crossAxisAlignment: CrossAxisAlignment.stretch,

                children: [
                  // [INTI]   Ikon gembok di bagian atas.
                  // [SYNTAX] Theme.of(context) = ambil tema aplikasi.
                  //          colorScheme.primary = warna utama tema.
                  Icon(
                    Icons.lock_person,
                    size: 72,
                    color: Theme.of(context).colorScheme.primary,
                  ),

                  // [INTI]   Jarak 12 piksel.
                  const SizedBox(height: 12),

                  // [INTI]   Judul "Masuk".
                  // [SYNTAX] textTheme.headlineMedium = gaya teks judul bawaan.
                  Text(
                    'Masuk',
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.headlineMedium,
                  ),

                  // [INTI]   Jarak 24 piksel.
                  const SizedBox(height: 24),

                  // [INTI]   FORM INPUT NAMA. (Kriteria 1: TextField + Controller)
                  // [DETAIL] Isi yang diketik user tersimpan di _namaController.
                  TextField(
                    // [INTI]   Menyambungkan TextField dengan controller-nya.
                    controller: _namaController,

                    // [INTI]   Tampilan kotak input.
                    // [SYNTAX] InputDecoration = label, ikon, border, error.
                    decoration: InputDecoration(
                      // [INTI]   Label di dalam kotak.
                      labelText: 'Nama',
                      // [INTI]   Ikon di sebelah kiri.
                      prefixIcon: const Icon(Icons.person),
                      // [INTI]   Garis tepi kotak.
                      border: const OutlineInputBorder(),
                      // [INTI]   Pesan error validasi. (Kriteria 4)
                      // [DETAIL] Jika _errorNama tidak null, teks merah muncul
                      //          di bawah kotak. Jika null, tidak muncul.
                      errorText: _errorNama,
                    ),
                  ),

                  // [INTI]   Jarak 16 piksel.
                  const SizedBox(height: 16),

                  // [INTI]   FORM INPUT PASSWORD.
                  TextField(
                    // [INTI]   Menyambungkan dengan controller password.
                    controller: _passwordController,

                    // [INTI]   Menyembunyikan teks jadi titik-titik.
                    // [DETAIL] Nilainya mengikuti _sembunyikanPassword.
                    obscureText: _sembunyikanPassword,

                    decoration: InputDecoration(
                      labelText: 'Password',
                      prefixIcon: const Icon(Icons.lock),
                      border: const OutlineInputBorder(),
                      // [INTI]   Pesan error password. (Kriteria 4)
                      errorText: _errorPassword,

                      // [INTI]   Tombol ikon mata di kanan kotak.
                      // [DETAIL] Ditekan -> password tampil/sembunyi.
                      suffixIcon: IconButton(
                        // [INTI]   Ikon berubah sesuai kondisi. (Kriteria 5: ternary)
                        // [SYNTAX] kondisi ? A : B
                        icon: Icon(
                          _sembunyikanPassword
                              ? Icons.visibility
                              : Icons.visibility_off,
                        ),

                        // [INTI]   Saat ditekan: balik nilai boolean + gambar ulang.
                        // [DETAIL] Contoh setState kedua di halaman ini. (Kriteria 1)
                        // [SYNTAX] () => ... = fungsi panah tanpa parameter.
                        //          !nilai = membalik true <-> false.
                        onPressed: () => setState(
                          () => _sembunyikanPassword = !_sembunyikanPassword,
                        ),
                      ),
                    ),
                  ),

                  // [INTI]   Jarak 24 piksel.
                  const SizedBox(height: 24),

                  // [INTI]   Tombol "Masuk".
                  // [DETAIL] Saat ditekan, menjalankan fungsi _login.
                  // [SYNTAX] FilledButton.icon = tombol berisi warna dengan ikon.
                  //          onPressed: _login -> kirim fungsi (tanpa tanda ()).
                  FilledButton.icon(
                    onPressed: _login,
                    icon: const Icon(Icons.login),
                    label: const Text('Masuk'),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
