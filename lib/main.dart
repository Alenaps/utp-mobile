import 'package:flutter/material.dart';
import 'pages/games_page.dart';
import 'pages/apps_page.dart';
import 'pages/explore_page.dart';
import 'pages/books_page.dart';

void main() {
  runApp(const PlayStoreApp()); // Menjalankan aplikasi utama
}

class PlayStoreApp extends StatefulWidget {
  const PlayStoreApp({super.key});

  @override
  State<PlayStoreApp> createState() => _PlayStoreAppState();
}

class _PlayStoreAppState extends State<PlayStoreApp> {
  int _selectedIndex = 0; // Menyimpan indeks tab yang dipilih

  final _pages = const [
    GamesPage(), // Halaman Game
    AppsPage(), // Halaman Aplikasi
    ExplorePage(), // Halaman Telusuri
    BooksPage(), // Halaman Buku
  ];

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Play Store',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        primarySwatch: Colors.green,
      ), // Tema utama
      home: Scaffold(
        body: _pages[_selectedIndex], // Menampilkan halaman sesuai tab aktif
        bottomNavigationBar: BottomNavigationBar(
          currentIndex: _selectedIndex, // Menunjukkan tab aktif
          type: BottomNavigationBarType.fixed, // Semua ikon tampil
          selectedItemColor: Colors.green, // Warna ikon aktif
          unselectedItemColor: Colors.grey, // Warna ikon tidak aktif
          onTap: (index) =>
              setState(() => _selectedIndex = index), // Ubah tab saat diklik
          items: const [
            BottomNavigationBarItem(
              icon: Icon(Icons.videogame_asset),
              label: 'Game',
            ),
            BottomNavigationBarItem(icon: Icon(Icons.apps), label: 'Aplikasi'),
            BottomNavigationBarItem(
              icon: Icon(Icons.explore),
              label: 'Telusuri',
            ),
            BottomNavigationBarItem(icon: Icon(Icons.menu_book), label: 'Buku'),
          ],
        ),
      ),
    );
  }
}
