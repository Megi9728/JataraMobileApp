import 'package:flutter/material.dart';
import '../../data/data_kendaraan.dart';
import '../../widget/kartu_kendaraan.dart';
import '../../widget/search_bar_kendaraan.dart';

class PageBeranda extends StatefulWidget {
  const PageBeranda({super.key});

  @override
  State<PageBeranda> createState() => _PageBerandaState();
}

class _PageBerandaState extends State<PageBeranda> {
  // Simpan data kendaraan yang sudah difilter
  List<Map<String, dynamic>> kendaraanDitampilkan = [];

  @override
  void initState() {
    super.initState();
    // Awalnya tampilkan semua kendaraan
    kendaraanDitampilkan = List.from(daftarKendaraan);
  }

  // Fungsi untuk memfilter kendaraan berdasarkan nama
  void cariKendaraan(String keyword) {
    setState(() {
      if (keyword.isEmpty) {
        // Kalau kosong, kembalikan ke daftar semula
        kendaraanDitampilkan = List.from(daftarKendaraan);
      } else {
        // Filter nama yang mengandung huruf yang diketik (mengabaikan huruf besar/kecil)
        kendaraanDitampilkan = daftarKendaraan
            .where((mobil) => mobil['name']
                .toString()
                .toLowerCase()
                .contains(keyword.toLowerCase()))
            .toList();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(15.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Daftar Kendaraan',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Color(0xFF0D1B3E)),
          ),
          const SizedBox(height: 15),
          
          // Masukkan Search Bar di sini
          SearchBarKendaraan(onChanged: cariKendaraan),
          const SizedBox(height: 15),

          Expanded(
            // Pakai GridView biar jadi 2 kolom (2x2)
            child: kendaraanDitampilkan.isEmpty
                ? const Center(child: Text('Kendaraan tidak ditemukan'))
                : GridView.builder(
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2, // Jumlah kolom
                      crossAxisSpacing: 10, // Jarak antar kolom
                      mainAxisSpacing: 10, // Jarak atas-bawah
                      childAspectRatio: 0.85, // Proporsi tinggi/lebar kotak
                    ),
                    itemCount: kendaraanDitampilkan.length,
                    itemBuilder: (context, index) {
                      return KartuKendaraan(mobil: kendaraanDitampilkan[index]);
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
