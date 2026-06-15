import 'package:flutter/material.dart';
import 'form_sewa.dart';

class HalamanDetailKendaraan extends StatelessWidget {
  final Map<String, dynamic> vehicle;
  const HalamanDetailKendaraan({super.key, required this.vehicle});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Detail Kendaraan',
          style: TextStyle(color: Colors.white),
        ),
        backgroundColor: const Color(0xFF0D1B3E),
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Menampilkan gambar kendaraan
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.network(
                  vehicle['image'],
                  width: double.infinity,
                  height: 200,
                  fit: BoxFit.contain,
                  errorBuilder: (context, error, stackTrace) => const Center(
                    child: Icon(
                      Icons.broken_image,
                      size: 100,
                      color: Colors.grey,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 20),
              Text(
                '${vehicle['name']}',
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 10),
              Text('Tipe: ${vehicle['type']}'),
              const SizedBox(height: 10),
              Text('Harga Sewa: Rp ${vehicle['price']} per hari'),
              const SizedBox(height: 10),
              Text('Kapasitas: ${vehicle['seats']} Kursi'),
              const SizedBox(height: 10),
              Text('Transmisi: ${vehicle['trans']}'),
              const SizedBox(height: 10),
              Text('Bahan Bakar: ${vehicle['fuel']}'),
              const SizedBox(height: 20),
              const Text(
                'Deskripsi:',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              Text(vehicle['deskripsi'] ?? 'Tidak ada deskripsi.'),
              const SizedBox(height: 30),

              ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => FormSewa(vehicle: vehicle),
                    ),
                  );
                },
                child: const Text('SEWA'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
