import 'package:flutter/material.dart';
import '../../core/widgets/anime_card.dart';

class LibraryScreen extends StatelessWidget {
  const LibraryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> savedAnime = [
      {
        'id': '1',
        'title': 'Jujutsu Kaisen',
        'image': 'https://m.media-amazon.com/images/M/MV5BNGY4MTg3NzgtMmFkZi00NTg5LWExYjItYjRlZmUyZDFhNWFlXkEyXkFqcGdeQXVyNjAwNDUxODI@._V1_.jpg',
        'rating': 8.7,
        'genre': 'Action',
      },
      {
        'id': '2',
        'title': 'Demon Slayer',
        'image': 'https://m.media-amazon.com/images/M/MV5BZjZjNzI5MDctY2YwNy00YWZlLWJlY2ItY2U1ZmMxZmE1NmRjXkEyXkFqcGdeQXVyNjAwNDUxODI@._V1_.jpg',
        'rating': 8.6,
        'genre': 'Action',
      },
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('MY LIBRARY'),
      ),
      body: GridView.builder(
        padding: const EdgeInsets.all(24),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          childAspectRatio: 0.7,
          crossAxisSpacing: 16,
          mainAxisSpacing: 16,
        ),
        itemCount: savedAnime.length,
        itemBuilder: (context, index) {
          return AnimeCard(data: savedAnime[index]);
        },
      ),
    );
  }
}
