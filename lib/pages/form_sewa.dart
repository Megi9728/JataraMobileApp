import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class FormSewa extends StatefulWidget {
  final Map<String, dynamic> vehicle;
  const FormSewa({super.key, required this.vehicle});

  @override
  State<FormSewa> createState() => _FormSewaState();
}

class _FormSewaState extends State<FormSewa> {
  final namaPenyewaController = TextEditingController();
  final durasiController = TextEditingController();
  int totalHarga = 0;
  int hargaPerHari = 0;

  @override
  void initState() {
    super.initState();
    String priceStr = widget.vehicle['price'].toString().replaceAll('.', '');
    hargaPerHari = int.tryParse(priceStr) ?? 0;
  }

  void _hitungTotal() {
    int durasi = int.tryParse(durasiController.text) ?? 0;
    setState(() {
      totalHarga = hargaPerHari * durasi;
    });
  }

  Future<void> _pesan() async {
    final prefs = await SharedPreferences.getInstance();
    List<String> daftarLama = prefs.getStringList('daftarPesanan') ?? [];
    
    Map<String, dynamic> pesananBaru = {
      'vehicleName': widget.vehicle['name'],
      'renterName': namaPenyewaController.text,
      'duration': durasiController.text,
      'totalPrice': totalHarga.toString(),
    };
    
    daftarLama.add(jsonEncode(pesananBaru));
    await prefs.setStringList('daftarPesanan', daftarLama);

    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Berhasil menyewa ${widget.vehicle['name']}!"), backgroundColor: Colors.green),
      );
      Navigator.popUntil(context, (route) => route.isFirst);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Form Sewa')),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Kendaraan: ${widget.vehicle['name']}', style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              const SizedBox(height: 5),
              Text('Harga per hari: Rp ${widget.vehicle['price']}', style: const TextStyle(fontSize: 16)),
            const SizedBox(height: 20),
            
            const Text('Nama Penyewa:', style: TextStyle(fontSize: 16)),
            const SizedBox(height: 8),
            TextField(
              controller: namaPenyewaController,
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                hintText: 'Masukkan nama Anda',
              ),
            ),
            const SizedBox(height: 20),
            
            const Text('Durasi (Hari):', style: TextStyle(fontSize: 16)),
            const SizedBox(height: 8),
            TextField(
              controller: durasiController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                hintText: 'Contoh: 1',
              ),
              onChanged: (val) => _hitungTotal(),
            ),
            const SizedBox(height: 20),

            Text('Total Harga: Rp $totalHarga', style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.blue)),
            const SizedBox(height: 30),

            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: _pesan,
                child: const Text('KONFIRMASI SEWA', style: TextStyle(fontSize: 16)),
              ),
            )
            ],
          ),
        ),
      ),
    );
  }
}
