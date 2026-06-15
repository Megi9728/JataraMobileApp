import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class PageDaftar extends StatefulWidget {
  const PageDaftar({super.key});

  @override
  State<PageDaftar> createState() => _PageDaftarState();
}

class _PageDaftarState extends State<PageDaftar> {
  // --- SECTION: Controller ---
  // Controller ini berfungsi untuk menangkap teks yang diketik oleh user di TextField
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final phoneController = TextEditingController();
  final passwordController = TextEditingController();

  // --- SECTION: Fungsi Pendaftaran ---
  // Fungsi ini dijalankan saat tombol "Daftar" ditekan
  // Kita menggunakan SharedPreferences untuk menyimpan data pendaftaran ke dalam memori lokal HP
  Future<void> prosesDaftar(BuildContext context) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('reg_name', nameController.text);
    await prefs.setString('reg_email', emailController.text);
    await prefs.setString('reg_phone', phoneController.text);
    await prefs.setString('reg_password', passwordController.text);
    
    // Hapus riwayat pesanan lama karena ini adalah akun baru
    await prefs.remove('daftarPesanan');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Daftar Akun',
          style: TextStyle(color: Colors.white),
        ),
        backgroundColor: const Color(0xFF0D1B3E),
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Center(
                child: Text(
                  'Buat Akun Baru',
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                ),
              ),
              const SizedBox(height: 30),
              const Text('Masukkan Nama:'),
              TextField(
                controller: nameController,
                decoration: const InputDecoration(
                  border: OutlineInputBorder(),
                  hintText: 'Nama Lengkap',
                ),
              ),
              const SizedBox(height: 15),
              const Text('Masukkan Email:'),
              TextField(
                controller: emailController,
                decoration: const InputDecoration(
                  border: OutlineInputBorder(),
                  hintText: 'Email Anda',
                ),
              ),
              const SizedBox(height: 15),
              const Text('Masukkan No. Telepon:'),
              TextField(
                controller: phoneController,
                keyboardType: TextInputType.phone,
                decoration: const InputDecoration(
                  border: OutlineInputBorder(),
                  hintText: 'Nomor Telepon Anda',
                ),
              ),
              const SizedBox(height: 15),
              const Text('Masukkan Password:'),
              TextField(
                controller: passwordController,
                obscureText: true,
                decoration: const InputDecoration(
                  border: OutlineInputBorder(),
                  hintText: 'Password Anda',
                ),
              ),
              const SizedBox(height: 30),
              // --- SECTION: Tombol Aksi ---
              Center(
                child: ElevatedButton(
                  onPressed: () async {
                    // Cek apakah semua inputan (nama, email, password) sudah diisi atau belum
                    if (nameController.text.isNotEmpty &&
                        emailController.text.isNotEmpty &&
                        phoneController.text.isNotEmpty &&
                        passwordController.text.isNotEmpty) {
                      
                      // Memanggil fungsi untuk menyimpan data
                      await prosesDaftar(context);
                      
                      if (context.mounted) {
                        // Menampilkan notifikasi kecil di bawah layar (SnackBar) saat sukses
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('Pendaftaran Berhasil! Silakan Login.')),
                        );
                        // Kembali ke halaman sebelumnya (Halaman Login)
                        Navigator.pop(context);
                      }
                    } else {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Semua kolom harus diisi!')),
                      );
                    }
                  },
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 15),
                  ),
                  child: const Text('DAFTAR'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
