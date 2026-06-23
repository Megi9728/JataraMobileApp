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
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadPesanan();
  }

  Future<void> _loadPesanan() async {
    final prefs = await SharedPreferences.getInstance();
    List<String> savedPesanan = prefs.getStringList('daftarPesanan') ?? [];
    
    setState(() {
      daftarPesanan = savedPesanan
          .map((item) => jsonDecode(item) as Map<String, dynamic>)
          .toList();
      isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    if (daftarPesanan.isEmpty) {
      return const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.receipt_long_outlined, size: 50, color: Colors.grey),
            SizedBox(height: 10),
            Text('Belum ada pesanan.', style: TextStyle(fontSize: 18)),
          ],
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.all(15),
      itemCount: daftarPesanan.length,
      itemBuilder: (context, index) {
        final pesanan = daftarPesanan[index];
        return Card(
          margin: const EdgeInsets.only(bottom: 15),
          elevation: 2,
          child: Padding(
            padding: const EdgeInsets.all(15.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Pesanan: ${pesanan['vehicleName']}',
                  style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                ),
                const SizedBox(height: 8),
                Text('Nama Penyewa: ${pesanan['renterName']}'),
                Text('Durasi: ${pesanan['duration']} Hari'),
                const SizedBox(height: 8),
                Text(
                  'Total Harga: ${pesanan['totalPrice']}',
                  style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.blue),
                ),
                const SizedBox(height: 15),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green, // Warna hijau agar berkesan 'Aksi Pembayaran'
                      foregroundColor: Colors.white,
                    ),
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Pembayaran Berhasil! Terima kasih telah menyewa kendaraan kami.'),
                          backgroundColor: Colors.green,
                        ),
                      );
                    },
                    child: const Text('BAYAR SEKARANG', style: TextStyle(fontWeight: FontWeight.bold)),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
