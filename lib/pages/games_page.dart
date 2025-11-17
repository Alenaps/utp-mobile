import 'package:flutter/material.dart';
import '../widgets/app_card.dart';
import '../widgets/section_header.dart';

class GamesPage extends StatelessWidget {
  const GamesPage({super.key});

  @override
  Widget build(BuildContext context) {
    // Data daftar game dengan nama, developer, rating, dan gambar
    final games = [
      {'name': 'Roblox', 'dev': 'Roblox Corporation', 'rating': 4.6, 'image': 'assets/games/roblox.png'},
      {'name': 'Mobile Legends', 'dev': 'Moonton', 'rating': 4.4, 'image': 'assets/games/ml.jpg'},
      {'name': 'PUBG Mobile', 'dev': 'Tencent Games', 'rating': 4.3, 'image': 'assets/games/pubg.jpg'},
      {'name': 'Free Fire', 'dev': 'Garena', 'rating': 4.1, 'image': 'assets/games/ff.jpg'},
      {'name': 'Candy Crush', 'dev': 'King', 'rating': 4.5, 'image': 'assets/games/candycrush.jpg'},
      {'name': 'Genshin Impact', 'dev': 'HoYoverse', 'rating': 4.6, 'image': 'assets/games/genshin.jpg'},
    ];

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white, // Warna latar app bar
        elevation: 1, // Bayangan tipis di bawah app bar
        automaticallyImplyLeading: false, // Hilangkan tombol back otomatis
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
                'Game',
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
          const SectionHeader(title: 'Populer', actionText: 'Lihat semua'),
          _horizontalList(games.take(4).toList()), // Daftar horizontal game populer
          const SectionHeader(title: 'Disarankan untuk Anda'),
          _gridGames(games), // Grid semua game
        ],
      ),
    );
  }

  // Widget daftar horizontal game
  Widget _horizontalList(List<Map<String, dynamic>> data) {
    return SizedBox(
      height: 210,
      child: ListView.separated(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        scrollDirection: Axis.horizontal,
        separatorBuilder: (_, __) => const SizedBox(width: 12),
        itemCount: data.length,
        itemBuilder: (_, i) {
          final game = data[i];
          return AppCard(
            name: game['name'],
            developer: game['dev'],
            rating: game['rating'],
            image: game['image'],
          );
        },
      ),
    );
  }

  // Widget tampilan grid game
  Widget _gridGames(List<Map<String, dynamic>> data) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: GridView.builder(
        physics: const NeverScrollableScrollPhysics(), // Nonaktifkan scroll grid
        shrinkWrap: true, // Agar menyesuaikan tinggi ListView
        itemCount: data.length,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2, // Dua kolom per baris
          childAspectRatio: 0.78, // Rasio lebar dan tinggi kartu
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
        ),
        itemBuilder: (_, i) {
          final game = data[i];
          return AppCard(
            name: game['name'],
            developer: game['dev'],
            rating: game['rating'],
            image: game['image'],
          );
        },
      ),
    );
  }
}
