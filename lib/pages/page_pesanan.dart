import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class PagePesanan extends StatefulWidget {
  const PagePesanan({super.key});

  @override
  State<PagePesanan> createState() => _PagePesananState();
}

class _PagePesananState extends State<PagePesanan> {
  List<Map<String, dynamic>> daftarPesanan = [];

  @override
  void initState() {
    super.initState();
    _loadPesanan();
  }

  Future<void> _loadPesanan() async {
    final prefs = await SharedPreferences.getInstance();
    List<String> savedPesanan = prefs.getStringList('daftarPesanan') ?? [];
    
    setState(() {
      daftarPesanan = savedPesanan.map((String item) => jsonDecode(item) as Map<String, dynamic>).toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    if (daftarPesanan.isEmpty) {
      return const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.receipt_long_outlined,
              size: 80,
              color: Colors.black87,
            ),
            SizedBox(height: 16),
            Text(
              'Halaman Pesanan',
              style: TextStyle(fontSize: 18, color: Colors.black87),
            ),
            SizedBox(height: 8),
            Text(
              'Kamu belum pesan apa-apa.',
              style: TextStyle(fontSize: 16, color: Colors.black54),
            ),
          ],
        ),
      );
    }

    return SingleChildScrollView(
      child: SizedBox(
        width: double.infinity,
        child: Column(
          children: [
            const Text(
              'Daftar Pesanan',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            for (var pesanan in daftarPesanan)
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Kendaraan: ${pesanan['vehicleName']}',
                      style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 5),
                    Text('Penyewa: ${pesanan['renterName']}', style: const TextStyle(fontSize: 16)),
                    const SizedBox(height: 5),
                    Text('Durasi Sewa: ${pesanan['duration']} hari', style: const TextStyle(fontSize: 16)),
                    const SizedBox(height: 5),
                    Text(
                      'Total Harga: Rp ${pesanan['totalPrice']}',
                      style: const TextStyle(fontSize: 16, color: Colors.blue, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 10),
                    const Divider(),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }
}
