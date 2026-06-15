import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class PageProfil extends StatefulWidget {
  const PageProfil({super.key});

  @override
  State<PageProfil> createState() => _PageProfilState();
}

class _PageProfilState extends State<PageProfil> {
  String userName = "..."; // Default sebelum data muncul
  String userEmail = "...";
  String userPhone = "...";

  @override
  void initState() {
    super.initState();
    _loadUserData(); // Panggil fungsi ambil data saat buka halaman
  }

  // Fungsi untuk mengambil data dari memori HP
  Future<void> _loadUserData() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      userName = prefs.getString('userName') ?? "Pengguna";
      userEmail = prefs.getString('userEmail') ?? "email@tidak.ada";
      userPhone = prefs.getString('userPhone') ?? "Belum ada no. telp";
    });
  }

  // Fungsi untuk Logout
  Future<void> prosesLogout(BuildContext context) async {
    final prefs = await SharedPreferences.getInstance();
    
    // Menghapus sesi login
    await prefs.remove('isLoggedIn');
    await prefs.remove('userName');
    await prefs.remove('userEmail');
    await prefs.remove('userPhone');

    if (context.mounted) {
      Navigator.pushReplacementNamed(context, '/login');
    }
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20.0),
      child: Column(
        children: [
          const SizedBox(height: 20),
          const Icon(Icons.account_circle, size: 100, color: Color(0xFF0D1B3E)),
          const Text(
            'Profil Saya',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          const Divider(),
          const SizedBox(height: 10),

          // Menampilkan informasi pengguna
          SizedBox(
            width: double.infinity,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Nama: $userName',
                  style: const TextStyle(fontSize: 18, color: Colors.black),
                ),
                const SizedBox(height: 8),
                Text(
                  'Email: $userEmail',
                  style: const TextStyle(fontSize: 18, color: Colors.black),
                ),
                const SizedBox(height: 8),
                Text(
                  'No. Telp: $userPhone',
                  style: const TextStyle(fontSize: 18, color: Colors.black),
                ),
              ],
            ),
          ),

          const SizedBox(height: 40),

          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 15),
            ),
            onPressed: () {
              prosesLogout(context);
            },
            child: const Text('KELUAR / LOGOUT'),
          ),
        ],
      ),
    );
  }
}
