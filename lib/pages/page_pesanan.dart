import 'package:flutter/material.dart';

class PagePesanan extends StatelessWidget {
  const PagePesanan({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.list_alt, size: 50),
          Text('Halaman Pesanan'),
          Text('Kamu belum pesan apa-apa.'),
        ],
      ),
    );
  }
}
