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

  List<Map<String, dynamic>> kendaraanDitampilkan = [];

  @override
  void initState() {
    super.initState();

    kendaraanDitampilkan = List.from(daftarKendaraan);
  }


  void cariKendaraan(String keyword) {
    setState(() {
      if (keyword.isEmpty) {

        kendaraanDitampilkan = List.from(daftarKendaraan);
      } else {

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
          

          SearchBarKendaraan(onChanged: cariKendaraan),
          const SizedBox(height: 15),

          Expanded(

            child: kendaraanDitampilkan.isEmpty
                ? const Center(child: Text('Kendaraan tidak ditemukan'))
                : GridView.builder(
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      crossAxisSpacing: 10,
                      mainAxisSpacing: 10,
                      childAspectRatio: 0.85,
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
