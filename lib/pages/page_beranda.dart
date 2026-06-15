import 'package:flutter/material.dart';
import '../data/data_kendaraan.dart';
import 'detail_kendaraan.dart';

class PageBeranda extends StatefulWidget {
  const PageBeranda({super.key});

  @override
  State<PageBeranda> createState() => _PageBerandaState();
}

class _PageBerandaState extends State<PageBeranda> {
  String searchQuery = '';

  @override
  Widget build(BuildContext context) {
    // Filter kendaraan berdasarkan input pencarian
    var filteredList = daftarKendaraan.where((mobil) {
      return mobil['name'].toString().toLowerCase().contains(
        searchQuery.toLowerCase(),
      );
    }).toList();

    return SingleChildScrollView(
      child: Column(
        children: [
          // Banner Promosi / Hiasan
          Padding(
            padding: const EdgeInsets.only(
              left: 16.0,
              right: 16.0,
              top: 16.0,
              bottom: 10.0,
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(12.0),
              child: Image.asset(
                'assets/banner.png',
                height: 160,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),
          ),

          const Text(
            'Daftar Kendaraan',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 10),

          // Kolom Pencarian Sederhana
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: TextField(
              decoration: InputDecoration(
                hintText: 'Cari kendaraan...',
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8.0),
                ),
                contentPadding: const EdgeInsets.symmetric(
                  vertical: 0,
                  horizontal: 16,
                ),
              ),
              onChanged: (value) {
                setState(() {
                  searchQuery = value;
                });
              },
            ),
          ),
          const SizedBox(height: 10),

          // Pakai looping sederhana untuk nampilin list yang sudah difilter
          for (var mobil in filteredList)
            ListTile(
              leading: ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: Image.network(
                  mobil['image'],
                  width: 60,
                  height: 60,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) => const Icon(
                    Icons.directions_car,
                    size: 40,
                    color: Colors.grey,
                  ),
                ),
              ),
              title: Text(mobil['name']),
              subtitle: Text('Harga: Rp ${mobil['price']}'),
              trailing: const Icon(Icons.arrow_forward),
              onTap: () {
                // Pindah ke detail
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) =>
                        HalamanDetailKendaraan(vehicle: mobil),
                  ),
                );
              },
            ),
        ],
      ),
    );
  }
}
