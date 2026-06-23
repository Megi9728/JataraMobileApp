import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'pages/auth/welcome_page.dart';
import 'pages/auth/page_login.dart';
import 'pages/auth/page_daftar.dart';
import 'pages/beranda/page_beranda.dart';
import 'pages/pesanan/page_pesanan.dart';
import 'pages/favorit/page_favorit.dart';
import 'pages/profil/page_profil.dart';

void main() {
  runApp(const RentalApp());
}

class RentalApp extends StatelessWidget {
  const RentalApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Jatara Rental',
      theme: ThemeData(
        primaryColor: const Color(0xFF0D1B3E),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF0D1B3E),
          secondary: const Color(0xFFFFD700),
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF0D1B3E),
          foregroundColor: Colors.white,
          centerTitle: true,
        ),
        useMaterial3: true,
      ),
      // Kita pakai FutureBuilder untuk cek status login di awal aplikasi jalan
      home: FutureBuilder<bool>(
        future: checkLoginStatus(),
        builder: (context, snapshot) {
          // Jika data belum siap, munculkan loading
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Scaffold(body: Center(child: CircularProgressIndicator()));
          }
          // Jika sudah login (true), langsung ke MainNavigation
          if (snapshot.data == true) {
            return const MainNavigation();
          }
          // Jika belum, ke WelcomePage
          return const WelcomePage();
        },
      ),
      routes: {
        '/main': (context) => const MainNavigation(),
        '/welcome': (context) => const WelcomePage(),
        '/login': (context) => const PageLogin(),
        '/daftar': (context) => const PageDaftar(),
      },
    );
  }

  // Fungsi cek login
  Future<bool> checkLoginStatus() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool('isLoggedIn') ?? false;
  }
}

class MainNavigation extends StatefulWidget {
  const MainNavigation({super.key});

  @override
  State<MainNavigation> createState() => _MainNavigationState();
}

class _MainNavigationState extends State<MainNavigation> {
  int _selectedIndex = 0;
  String userInitial = "?"; // Default kalau nama tidak ada

  final List<Widget> _pages = const [
    PageBeranda(),
    PagePesanan(),
    PageFavorit(),
    PageProfil(),
  ];

  @override
  void initState() {
    super.initState();
    _loadUserInitial(); // Ambil inisial nama saat aplikasi dibuka
  }

  // Fungsi ambil nama dan potong jadi 1 huruf depan
  Future<void> _loadUserInitial() async {
    final prefs = await SharedPreferences.getInstance();
    String? name = prefs.getString('userName');
    if (name != null && name.isNotEmpty) {
      setState(() {
        userInitial = name.substring(0, 1).toUpperCase();
      });
    }
  }

  void _onNavTap(int index) {
    setState(() => _selectedIndex = index);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F6FA),
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: const Row(
          children: [
            Text(
              'JATARA',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
            ),
          ],
        ),
        actions: [
          // Lingkaran Inisial Nama di kanan atas
          GestureDetector(
            onTap: () => _onNavTap(3), // Klik inisial langsung ke Profil
            child: Container(
              margin: const EdgeInsets.only(right: 14),
              width: 38,
              height: 38,
              decoration: const BoxDecoration(
                color: Color(0xFFFFD700),
                shape: BoxShape.circle,
              ),
              child: Center(
                child: Text(
                  userInitial, // Ini adalah huruf depan namamu!
                  style: const TextStyle(
                    color: Color(0xFF0D1B3E),
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
      body: _pages[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: _onNavTap,
        type: BottomNavigationBarType.fixed,
        selectedItemColor: const Color(0xFF0D1B3E),
        unselectedItemColor: Colors.grey,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home_outlined), label: 'Beranda'),
          BottomNavigationBarItem(icon: Icon(Icons.receipt_long_outlined), label: 'Pesanan'),
          BottomNavigationBarItem(icon: Icon(Icons.favorite_border), label: 'Favorit'),
          BottomNavigationBarItem(icon: Icon(Icons.person_outline), label: 'Profil'),
        ],
      ),
    );
  }
}
