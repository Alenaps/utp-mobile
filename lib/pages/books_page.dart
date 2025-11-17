import 'package:flutter/material.dart';
import '../widgets/section_header.dart';
import '../widgets/app_card.dart';

class BooksPage extends StatelessWidget {
  const BooksPage({super.key});

  @override
  Widget build(BuildContext context) {
    // Data buku dengan nama, penulis, rating, dan gambar
    final books = [
      {'name': 'Atomic Habits', 'dev': 'James Clear', 'rating': 4.9, 'image': 'assets/books/atomic_habits.jpg'},
      {'name': 'The Psychology of Money', 'dev': 'Morgan Housel', 'rating': 4.8, 'image': 'assets/books/psyco_money.jpg'},
      {'name': 'Ikigai', 'dev': 'Héctor García', 'rating': 4.6, 'image': 'assets/books/ikigai.jpg'},
      {'name': 'Rich Dad Poor Dad', 'dev': 'Robert Kiyosaki', 'rating': 4.7, 'image': 'assets/books/richdad.jpg'},
    ];

    // Daftar kategori buku
    final categories = [
      'Self Improvement',
      'Keuangan',
      'Bisnis',
      'Novel',
      'Edukasi',
      'Motivasi',
      'Psikologi',
      'Spiritual',
    ];

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 1, // Bayangan tipis di bawah app bar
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
                'Buku',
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
          const SectionHeader(title: 'Kategori Buku'),
          _categoryWrap(categories), // Tampilkan kategori buku
          const SectionHeader(title: 'Buku Populer'),
          _horizontalList(books), // Daftar buku populer
          const SectionHeader(title: 'Rekomendasi untuk Anda'),
          _horizontalList(books.reversed.toList()), // Daftar rekomendasi
        ],
      ),
    );
  }

  // Widget daftar chip kategori buku
  Widget _categoryWrap(List<String> categories) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Wrap(
        spacing: 8,
        runSpacing: 8,
        children: categories
            .map((cat) => Chip(
                  label: Text(cat),
                  backgroundColor: Colors.blue[50], // Warna latar chip
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                ))
            .toList(),
      ),
    );
  }

  // Widget daftar horizontal buku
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
