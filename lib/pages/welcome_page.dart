import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class WelcomePage extends StatefulWidget {
  const WelcomePage({super.key});

  @override
  State<WelcomePage> createState() => _WelcomePageState();
}

class _WelcomePageState extends State<WelcomePage> {
  final nameController = TextEditingController();
  final emailController = TextEditingController();

  // Fungsi untuk simpan data login
  Future<void> simpanLogin() async {
    final prefs = await SharedPreferences.getInstance();
    // Simpan status kalau user sudah login
    await prefs.setBool('isLoggedIn', true);
    // Simpan nama yang diketik user
    await prefs.setString('userName', nameController.text);
    await prefs.setString('userEmail', emailController.text);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Selamat Datang'),
        backgroundColor: Colors.blue,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            const Text(
              'Jatara Rental',
              style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            const Text('Masukkan Nama:'),
            TextField(
              controller: nameController,
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                hintText: 'Nama Lengkap',
              ),
            ),
            const SizedBox(height: 10),
            const Text('Masukkan Email:'),
            TextField(
              controller: emailController,
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                hintText: 'Email Anda',
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () async {
                if (nameController.text != "" && emailController.text != "") {
                  // Panggil fungsi simpan login
                  await simpanLogin();
                  
                  // Pindah ke halaman main
                  if (mounted) {
                    Navigator.pushReplacementNamed(context, '/main');
                  }
                } else {
                  print("Isi dulu bro!");
                }
              },
              child: const Text('MASUK KE BERANDA'),
            ),
          ],
        ),
      ),
    );
  }
}
