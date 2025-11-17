import 'package:flutter/material.dart';
import '../widgets/section_header.dart';
import '../widgets/app_card.dart';

class ExplorePage extends StatelessWidget {
  const ExplorePage({super.key});

  @override
  Widget build(BuildContext context) {
    // Data aplikasi untuk bagian rekomendasi
    final exploreApps = [
      {'name': 'Spotify', 'dev': 'Spotify AB', 'rating': 4.5, 'image': 'assets/apps/spotify.png'},
      {'name': 'Netflix', 'dev': 'Netflix, Inc.', 'rating': 4.3, 'image': 'assets/apps/netflix.png'},
      {'name': 'Pinterest', 'dev': 'Pinterest', 'rating': 4.6, 'image': 'assets/apps/pinterest.png'},
      {'name': 'CapCut', 'dev': 'Bytedance Pte. Ltd.', 'rating': 4.2, 'image': 'assets/apps/capcut.png'},
    ];

    // Daftar kategori populer
    final categories = [
      'Musik & Audio',
      'Fotografi',
      'Sosial',
      'Produktivitas',
      'Belanja',
      'Gaya Hidup',
      'Edukasi',
      'Bisnis',
    ];

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 1,
        automaticallyImplyLeading: false, // Hilangkan tombol kembali
        titleSpacing: 0,
        title: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: Row(
            children: [
              // Logo Play Store
              Image.asset(
                'assets/logo.png',
                height: 28,
                errorBuilder: (context, error, stackTrace) {
                  return const Icon(Icons.store, color: Colors.green);
                },
              ),
              const SizedBox(width: 12),
              // Judul halaman
              const Text(
                'Telusuri',
                style: TextStyle(
                  color: Colors.black,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const Spacer(),
              // Foto profil pengguna
              ClipOval(
                child: Image.asset(
                  'assets/profile.jpg',
                  height: 35,
                  width: 35,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) {
                    return const Icon(Icons.person, color: Colors.grey);
                  },
                ),
              ),
            ],
          ),
        ),
      ),

      // Isi halaman
      body: ListView(
        children: [
          const SectionHeader(title: 'Kategori Populer'),
          _categoryWrap(categories), // Menampilkan daftar kategori
          const SectionHeader(title: 'Rekomendasi untuk Anda'),
          _horizontalList(exploreApps), // Menampilkan aplikasi rekomendasi
        ],
      ),
    );
  }

  // Widget untuk menampilkan chip kategori
  Widget _categoryWrap(List<String> categories) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Wrap(
        spacing: 8,
        runSpacing: 8,
        children: categories
            .map((cat) => Chip(
                  label: Text(cat),
                  backgroundColor: Colors.green[50], // Warna latar chip
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                ))
            .toList(),
      ),
    );
  }

  // Widget daftar horizontal aplikasi
  Widget _horizontalList(List<Map<String, dynamic>> data) {
    return SizedBox(
      height: 210,
      child: ListView.separated(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        scrollDirection: Axis.horizontal,
        separatorBuilder: (_, __) => const SizedBox(width: 12),
        itemCount: data.length,
        itemBuilder: (_, i) {
          final app = data[i];
          return AppCard(
            name: app['name'],
            developer: app['dev'],
            rating: app['rating'],
            image: app['image'],
          );
        },
      ),
    );
  }
}
