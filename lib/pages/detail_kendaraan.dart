import 'package:flutter/material.dart';

class HalamanDetailKendaraan extends StatelessWidget {
  final Map<String, dynamic> vehicle;
  const HalamanDetailKendaraan({super.key, required this.vehicle});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Detail Mobil'),
        backgroundColor: Colors.blue,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Nama: ${vehicle['name']}', style: const TextStyle(fontSize: 20)),
            const SizedBox(height: 10),
            Text('Tipe: ${vehicle['type']}'),
            const SizedBox(height: 10),
            Text('Harga Sewa: Rp ${vehicle['price']} per hari'),
            const SizedBox(height: 20),
            const Text('Deskripsi:', style: TextStyle(fontWeight: FontWeight.bold)),
            Text(vehicle['deskripsi'] ?? 'Tidak ada deskripsi.'),
            const SizedBox(height: 30),
            
            ElevatedButton(
              onPressed: () {
                print("Berhasil sewa!");
              },
              child: const Text('KLIK UNTUK SEWA'),
            ),
          ],
        ),
      ),
    );
  }
}
