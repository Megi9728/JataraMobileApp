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

  Future<void> _pesan() async {
    if (namaPenyewaController.text.isEmpty || durasiController.text.isEmpty) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text("Harap isi semua data!")));
      return;
    }

    final prefs = await SharedPreferences.getInstance();
    List<String> daftarLama = prefs.getStringList('daftarPesanan') ?? [];

    Map<String, dynamic> pesananBaru = {
      'vehicleName': widget.vehicle['name'],
      'renterName': namaPenyewaController.text,
      'duration': durasiController.text,
      'totalPrice':
          "Rp ${widget.vehicle['price']} x ${durasiController.text} Hari",
    };

    daftarLama.add(jsonEncode(pesananBaru));
    await prefs.setStringList('daftarPesanan', daftarLama);

    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("Berhasil menyewa ${widget.vehicle['name']}!"),
          backgroundColor: Colors.green,
        ),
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
              Text(
                'Kendaraan: ${widget.vehicle['name']}',
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 5),
              Text(
                'Harga per hari: Rp ${widget.vehicle['price']}',
                style: const TextStyle(fontSize: 16),
              ),
              const SizedBox(height: 30),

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
              ),
              const SizedBox(height: 40),

              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF0D1B3E),
                    foregroundColor: Colors.white,
                  ),
                  onPressed: _pesan,
                  child: const Text(
                    'KONFIRMASI SEWA',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
