import 'package:flutter/material.dart';
import '../widgets/app_card.dart';
import '../widgets/section_header.dart';

class AppsPage extends StatelessWidget {
  const AppsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final apps = [
      {
        'name': 'Instagram',
        'dev': 'Meta Platforms',
        'rating': 4.5,
        'image': 'assets/apps/ig.jpg',
      },
      {
        'name': 'TikTok',
        'dev': 'ByteDance',
        'rating': 4.3,
        'image': 'assets/apps/tik-tok.png',
      },
      {
        'name': 'WhatsApp',
        'dev': 'Meta Platforms',
        'rating': 4.6,
        'image': 'assets/apps/wa.jpg',
      },
      {
        'name': 'Telegram',
        'dev': 'Telegram FZ-LLC',
        'rating': 4.4,
        'image': 'assets/apps/telegram.png',
      },
      {
        'name': 'Shopee',
        'dev': 'Shopee',
        'rating': 4.2,
        'image': 'assets/apps/shopee.png',
      },
      {
        'name': 'Gojek',
        'dev': 'PT Gojek Indonesia',
        'rating': 4.5,
        'image': 'assets/apps/gojek.png',
      },
    ];

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 1,
        automaticallyImplyLeading: false,
        titleSpacing: 0,
        title: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: Row(
            children: [
              Image.asset(
                'assets/logo.png',
                height: 28,
                errorBuilder: (context, error, stackTrace) {
                  return const Icon(Icons.store, color: Colors.green);
                },
              ),
              const SizedBox(width: 12),
              const Text(
                'Aplikasi',
                style: TextStyle(
                  color: Colors.black,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const Spacer(),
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

      body: ListView(
        children: [
          const SectionHeader(
            title: 'Aplikasi Populer',
            actionText: 'Lihat semua',
          ),
          _horizontalList(apps.take(4).toList()),
          const SectionHeader(title: 'Disarankan untuk Anda'),
          _gridApps(apps),
        ],
      ),
    );
  }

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

  Widget _gridApps(List<Map<String, dynamic>> data) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: GridView.builder(
        physics: const NeverScrollableScrollPhysics(),
        shrinkWrap: true,
        itemCount: data.length,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          childAspectRatio: 0.78,
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
        ),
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
