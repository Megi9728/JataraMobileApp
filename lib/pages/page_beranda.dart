import 'package:flutter/material.dart';
import '../data/data_kendaraan.dart';
import 'detail_kendaraan.dart';

class PageBeranda extends StatelessWidget {
  const PageBeranda({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          const Text(
            'Daftar Kendaraan',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 10),
          
          // Pakai looping sederhana untuk nampilin list
          for (var mobil in daftarKendaraan)
            ListTile(
              leading: const Icon(Icons.car_repair),
              title: Text(mobil['name']),
              subtitle: Text('Harga: Rp ${mobil['price']}'),
              trailing: const Icon(Icons.arrow_forward),
              onTap: () {
                // Pindah ke detail
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => HalamanDetailKendaraan(vehicle: mobil),
                  ),
                );
              },
            ),
        ],
      ),
    );
  }
}
