import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class PageProfil extends StatefulWidget {
  const PageProfil({super.key});

  @override
  State<PageProfil> createState() => _PageProfilState();
}

class _PageProfilState extends State<PageProfil> {
  String userName = "..."; 
  String userEmail = "...";
  String userTelp = "";

  @override
  void initState() {
    super.initState();
    _loadUserData(); 
  }

  // Fungsi untuk mengambil data dari memori HP
  Future<void> _loadUserData() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      userName = prefs.getString('userName') ?? "Pengguna";
      userEmail = prefs.getString('userEmail') ?? "email@tidak.ada";
      userTelp = prefs.getString('userTelp') ?? "";
    });
  }

  // Fungsi untuk Logout
  Future<void> prosesLogout(BuildContext context) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.clear();
    if (context.mounted) {
      Navigator.pushNamedAndRemoveUntil(context, '/welcome', (route) => false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Center(
        child: Column(
          children: [
            const SizedBox(height: 20),
            const Icon(Icons.account_circle, size: 100, color: Color(0xFF0D1B3E)),
            const Text('Profil Saya', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
            const Divider(),
            const SizedBox(height: 10),
            
            // Menampilkan Nama, Email & Telp
            Text('Nama: $userName', style: const TextStyle(fontSize: 18)),
            const SizedBox(height: 5),
            Text('Email: $userEmail', style: const TextStyle(fontSize: 16, color: Colors.grey)),
            if (userTelp.isNotEmpty) ...[
              const SizedBox(height: 5),
              Text('No. Telp: $userTelp', style: const TextStyle(fontSize: 16, color: Colors.grey)),
            ],
            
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
      ),
    );
  }
}
