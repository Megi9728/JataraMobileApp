import 'package:flutter/material.dart';

class SearchBarKendaraan extends StatelessWidget {
  final Function(String) onChanged;

  const SearchBarKendaraan({super.key, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return TextField(
      onChanged: onChanged, // Tetap biarkan fungsi ini agar pencarian tetap jalan
      decoration: InputDecoration(
        hintText: 'Cari Nama kendaraan',
        prefixIcon: const Icon(Icons.search),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10.0),
          borderSide: const BorderSide(color: Colors.black),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10.0),
          borderSide: const BorderSide(color: Colors.black),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10.0),
          borderSide: const BorderSide(color: Colors.black),
        ),
        contentPadding: EdgeInsets.zero,
        filled: true,
        fillColor: Colors.white,
      ),
    );
  }
}
