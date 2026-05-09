import 'package:flutter/material.dart';

class PageFavorit extends StatelessWidget {
  const PageFavorit({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.favorite, color: Colors.red, size: 50),
          Text('Halaman Favorit'),
          Text('Belum ada mobil favorit.'),
        ],
      ),
    );
  }
}
