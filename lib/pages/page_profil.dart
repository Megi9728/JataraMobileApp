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
    });
  }

  // Fungsi untuk Logout
  Future<void> prosesLogout(BuildContext context) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.clear();
    if (context.mounted) {
      Navigator.pushReplacementNamed(context, '/welcome');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        children: [
          const SizedBox(height: 20),
          const Icon(Icons.account_circle, size: 100, color: Colors.blue),
          const Text('Profil Saya', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
          const Divider(),
          const SizedBox(height: 10),
          
          // Menampilkan Nama & Email yang tadi diinput
          Text('Nama: $userName', style: const TextStyle(fontSize: 18)),
          const SizedBox(height: 5),
          Text('Email: $userEmail', style: const TextStyle(fontSize: 16, color: Colors.grey)),
          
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
