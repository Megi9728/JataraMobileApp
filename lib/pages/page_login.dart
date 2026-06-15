import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class PageLogin extends StatefulWidget {
  const PageLogin({super.key});

  @override
  State<PageLogin> createState() => _PageLoginState();
}

class _PageLoginState extends State<PageLogin> {
  // --- SECTION: Controller ---
  // Controller digunakan untuk mengambil teks yang diinput oleh user
  final usernameEmailController = TextEditingController();
  final passwordController = TextEditingController();

  // --- SECTION: Fungsi Login ---
  // Fungsi ini bertugas memverifikasi data login
  Future<void> prosesLogin() async {
    final prefs = await SharedPreferences.getInstance();
    
    // 1. Ambil data yang sudah tersimpan saat proses pendaftaran
    String savedName = prefs.getString('reg_name') ?? '';
    String savedEmail = prefs.getString('reg_email') ?? '';
    String savedPhone = prefs.getString('reg_phone') ?? '';
    String savedPassword = prefs.getString('reg_password') ?? '';
    
    // 2. Ambil data yang sedang diketik user di halaman login
    String inputUser = usernameEmailController.text;
    String inputPass = passwordController.text;

    // 3. Validasi apakah inputan kosong
    if (inputUser.isEmpty || inputPass.isEmpty) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Mohon lengkapi formulir terlebih dahulu.")));
      }
      return; // Hentikan fungsi jika kosong
    }

    // 4. Pengecekan kecocokan data
    // Boleh pakai Username (Name) ATAU Email, asalkan password-nya sama
    if ((inputUser == savedName || inputUser == savedEmail) && inputPass == savedPassword) {
      // Jika sukses, ubah status login jadi true
      await prefs.setBool('isLoggedIn', true);
      // Simpan data user aktif (yang sedang login) agar dipakai di halaman profil
      await prefs.setString('userName', savedName);
      await prefs.setString('userEmail', savedEmail);
      await prefs.setString('userPhone', savedPhone);
      
      if (mounted) {
        // Pindah ke halaman utama (MainNavigation) dan hapus halaman login dari riwayat (pushReplacement)
        Navigator.pushReplacementNamed(context, '/main');
      }
    } else {
      // Jika gagal, tampilkan pesan error
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Username/Email atau Password salah!")));
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Login',
          style: TextStyle(color: Colors.white),
        ),
        backgroundColor: const Color(0xFF0D1B3E),
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: SingleChildScrollView(
          child: Column(
            children: [
            Image.asset(
              'assets/logo.png', // Logo Jatara
              height: 120,       // Ukuran pas, tidak terlalu besar/kecil
              fit: BoxFit.contain, // Membuat gambar tetap jernih dan proporsional
            ),
            const SizedBox(height: 20),
            const Text('Masukkan Username/Email:'),
            TextField(
              controller: usernameEmailController,
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                hintText: 'Username atau Email Anda',
              ),
            ),
            const SizedBox(height: 10),
            const Text('Masukkan Password:'),
            TextField(
              controller: passwordController,
              obscureText: true,
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                hintText: 'Password Anda',
              ),
            ),
            const SizedBox(height: 20),
            // --- SECTION: Tombol Login ---
            ElevatedButton(
              onPressed: () async {
                await prosesLogin(); // Panggil fungsi login di atas
              },
              child: const Text('MASUK'),
            ),
            const SizedBox(height: 20),
            // --- SECTION: Tautan Pendaftaran ---
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text('Jika kamu belum punya akun, '),
                // GestureDetector untuk membuat teks bisa diklik seperti link
                GestureDetector(
                  onTap: () {
                    // Pindah ke halaman pendaftaran
                    Navigator.pushNamed(context, '/register');
                  },
                  child: const Text(
                    'Daftar Sekarang',
                    style: TextStyle(
                      color: Colors.blue,
                      fontWeight: FontWeight.bold,
                      decoration: TextDecoration.underline,
                    ),
                  ),
                ),
              ],
            ),
            ],
          ),
        ),
      ),
    );
  }
}
