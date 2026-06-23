import 'package:flutter/material.dart';
import '../pages/beranda/detail_kendaraan.dart';

class KartuKendaraan extends StatelessWidget {
  final Map<String, dynamic> mobil;

  const KartuKendaraan({super.key, required this.mobil});

  @override
  Widget build(BuildContext context) {
    // Card yang cocok untuk format kotak (grid)
    return Card(
      color: Colors.white,
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      child: InkWell(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => HalamanDetailKendaraan(vehicle: mobil),
            ),
          );
        },
        child: Padding(
          padding: const EdgeInsets.all(10.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Expanded(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: Image.network(
                    mobil['image'] ?? 'https://via.placeholder.com/150',
                    width: double.infinity,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) => const Icon(
                      Icons.directions_car,
                      size: 50,
                      color: Color(0xFF0D1B3E),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 10),
              Text(
                mobil['name'],
                textAlign: TextAlign.center,
                style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              ),
              const SizedBox(height: 5),
              Text(
                'Rp ${mobil['price']}',
                style: const TextStyle(color: Colors.blueGrey, fontSize: 14),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
