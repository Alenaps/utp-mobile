import 'package:flutter/material.dart';

class SectionHeader extends StatelessWidget {
  final String title; // Judul bagian
  final String? actionText; // Teks aksi "Lihat semua"
  final VoidCallback? onActionTap; // Fungsi saat teks aksi ditekan

  const SectionHeader({
    super.key,
    required this.title,
    this.actionText,
    this.onActionTap,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 8), // Jarak tepi
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween, // Judul kiri, aksi kanan
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold, // Huruf tebal
            ),
          ),
          if (actionText != null) // Jika ada teks aksi
            GestureDetector(
              onTap: onActionTap, // Jalankan aksi saat ditekan
              child: Text(
                actionText!,
                style: const TextStyle(
                  fontSize: 14,
                  color: Colors.green, // Warna teks aksi
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
        ],
      ),
    );
  }
}
