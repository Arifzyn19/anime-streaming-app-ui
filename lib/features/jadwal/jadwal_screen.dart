import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../core/constants/app_colors.dart';
import '../../core/widgets/glass_container.dart';

class JadwalScreen extends StatelessWidget {
  const JadwalScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('JADWAL RILIS'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          _buildDayGroup('Monday', [
            {'title': 'Solo Leveling', 'time': '22:00'},
            {'title': 'Mashle: Magic and Muscles', 'time': '23:30'},
          ]),
          _buildDayGroup('Tuesday', [
            {'title': 'Black Clover', 'time': '18:00'},
          ]),
          _buildDayGroup('Wednesday', [
            {'title': 'One Piece', 'time': '09:00'},
            {'title': 'Blue Lock', 'time': '23:00'},
          ]),
        ],
      ),
    );
  }

  Widget _buildDayGroup(String day, List<Map<String, String>> items) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 16.0),
          child: Text(
            day,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
        ),
        ...items.map((item) => Container(
          margin: const EdgeInsets.only(bottom: 12),
          child: GlassContainer(
            padding: const EdgeInsets.all(16),
            borderRadius: 16,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  item['title']!,
                  style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w600),
                ),
                Text(
                  item['time']!,
                  style: const TextStyle(color: AppColors.mutedText),
                ),
              ],
            ),
          ).animate().slideX(begin: 0.1, duration: 400.ms),
        )),
      ],
    );
  }
}
