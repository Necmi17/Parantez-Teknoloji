import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Parantez King'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Icon(Icons.style, size: 72),
            const SizedBox(height: 16),
            const Text(
              'KING KART OYUNU',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            const Text(
              'İleride koz, ceza puanları ve masaları kolayca özelleştirebileceğiniz başlangıç ekranı.',
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 36),
            FilledButton.icon(
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Yeni oyun ekranını bir sonraki adımda ekleyeceğiz!'),
                  ),
                );
              },
              icon: const Icon(Icons.play_arrow),
              label: const Text('Yeni Oyun Başlat'),
            ),
            const SizedBox(height: 12),
            OutlinedButton.icon(
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Kurallar ve puan ayarları ekranı yakında.'),
                  ),
                );
              },
              icon: const Icon(Icons.tune),
              label: const Text('Ceza ve Koz Kuralları'),
            ),
          ],
        ),
      ),
    );
  }
}
