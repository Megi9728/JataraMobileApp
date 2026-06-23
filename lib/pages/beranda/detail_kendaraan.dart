import 'package:flutter/material.dart';
import 'form_sewa.dart';

class HalamanDetailKendaraan extends StatelessWidget {
  final Map<String, dynamic> vehicle;
  const HalamanDetailKendaraan({super.key, required this.vehicle});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Detail Kendaraan'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (vehicle['image'] != null)
              Center(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: Image.network(
                    vehicle['image'],
                    height: 200,
                    width: double.infinity,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) => const Icon(
                      Icons.directions_car,
                      size: 100,
                      color: Color(0xFF0D1B3E),
                    ),
                  ),
                ),
              ),
            const SizedBox(height: 20),
            Text('Nama: ${vehicle['name']}', style: const TextStyle(fontSize: 20)),
            const SizedBox(height: 10),
            Text('Tipe: ${vehicle['type']}'),
            const SizedBox(height: 10),
            Text('Harga Sewa: Rp ${vehicle['price']} per hari'),
            const SizedBox(height: 20),
            const Text('Deskripsi:', style: TextStyle(fontWeight: FontWeight.bold)),
            Text(vehicle['deskripsi'] ?? 'Tidak ada deskripsi.'),
            const SizedBox(height: 30),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF0D1B3E),
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => FormSewa(vehicle: vehicle),
                    ),
                  );
                },
                child: const Text('SEWA KENDARAAN INI', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
