import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../core/constants/app_colors.dart';
import '../../core/widgets/glass_container.dart';
import '../../core/widgets/anime_card.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> featuredAnime = [
      {
        'id': '1',
        'title': 'Jujutsu Kaisen',
        'image': 'https://m.media-amazon.com/images/M/MV5BNGY4MTg3NzgtMmFkZi00NTg5LWExYjItYjRlZmUyZDFhNWFlXkEyXkFqcGdeQXVyNjAwNDUxODI@._V1_.jpg',
        'rating': 8.7,
        'genre': 'Action, Supernatural',
        'year': '2020',
        'duration': '24m',
        'about': 'A boy swallows a cursed talisman - the finger of a demon - and becomes cursed himself. He enters a shaman\'s school to be able to locate the demon\'s other body parts and thus exorcise himself.',
      },
      {
        'id': '2',
        'title': 'Demon Slayer',
        'image': 'https://m.media-amazon.com/images/M/MV5BZjZjNzI5MDctY2YwNy00YWZlLWJlY2ItY2U1ZmMxZmE1NmRjXkEyXkFqcGdeQXVyNjAwNDUxODI@._V1_.jpg',
        'rating': 8.6,
        'genre': 'Action, Fantasy',
        'year': '2019',
        'duration': '24m',
        'about': 'A family is attacked by demons and only two members survive - Tanjiro and his sister Nezuko, who is turning into a demon slowly. Tanjiro sets out to become a demon slayer to avenge his family and cure his sister.',
      },
    ];

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            floating: true,
            pinned: false,
            expandedHeight: 80,
            flexibleSpace: FlexibleSpaceBar(
              titlePadding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
              title: Row(
                children: [
                  const Text(
                    'ANIME',
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w900,
                      letterSpacing: 2,
                    ),
                  ),
                  const Text(
                    'FLOW',
                    style: TextStyle(
                      color: AppColors.mutedText,
                      fontWeight: FontWeight.w300,
                      letterSpacing: 2,
                    ),
                  ),
                  const Spacer(),
                  const Icon(Icons.notifications_none, color: Colors.white, size: 24),
                ],
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 16),
                  const GlassContainer(
                    padding: EdgeInsets.symmetric(horizontal: 16),
                    borderRadius: 16,
                    child: TextField(
                      decoration: InputDecoration(
                        hintText: 'Search your favorite anime...',
                        border: InputBorder.none,
                        hintStyle: TextStyle(color: AppColors.mutedText),
                        icon: Icon(Icons.search, color: AppColors.mutedText),
                      ),
                    ),
                  ).animate().fade().slideY(begin: 0.1),
                  const SizedBox(height: 32),
                  _buildSectionHeader('Categories'),
                  const SizedBox(height: 16),
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: [
                        _CategoryChip(label: 'All', isSelected: true),
                        _CategoryChip(label: 'Action'),
                        _CategoryChip(label: 'Comedy'),
                        _CategoryChip(label: 'Romance'),
                        _CategoryChip(label: 'Fantasy'),
                      ],
                    ),
                  ).animate().fade(delay: 200.ms).slideX(begin: 0.1),
                  const SizedBox(height: 32),
                  _buildSectionHeader('Featured Anime'),
                  const SizedBox(height: 16),
                  SizedBox(
                    height: 320,
                    child: ListView.separated(
                      scrollDirection: Axis.horizontal,
                      itemCount: featuredAnime.length,
                      separatorBuilder: (_, __) => const SizedBox(width: 20),
                      itemBuilder: (context, index) {
                        return AnimeCard(
                          data: featuredAnime[index],
                          width: 200,
                          height: 300,
                        );
                      },
                    ),
                  ).animate().fade(delay: 400.ms).slideY(begin: 0.1),
                  const SizedBox(height: 32),
                  _buildSectionHeader('New Episodes'),
                  const SizedBox(height: 16),
                  // Additional list...
                  const SizedBox(height: 120), // Bottom nav space
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        const Text(
          'See All',
          style: TextStyle(
            fontSize: 14,
            color: AppColors.mutedText,
          ),
        ),
      ],
    );
  }
}

class _CategoryChip extends StatelessWidget {
  final String label;
  final bool isSelected;

  const _CategoryChip({required this.label, this.isSelected = false});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(right: 12),
      child: GlassContainer(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        borderRadius: 12,
        border: isSelected ? Border.all(color: Colors.white.withOpacity(0.5), width: 1) : null,
        child: Text(
          label,
          style: TextStyle(
            color: isSelected ? Colors.white : AppColors.secondaryText,
            fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
          ),
        ),
      ),
    );
  }
}
