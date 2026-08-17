import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../widgets/section_header.dart';

class AshramScreen extends StatelessWidget {
  const AshramScreen({super.key});

  static const _spaces = [
    ('Nirvana Grove', 'An enclosed energy space for exclusive half-hour silent sittings.'),
    ('Kabir Temple', 'Dedicated to the mystic poet Kabir, steeped in spiritual ambiance.'),
    ('Jesus Temple', 'A statue of Jesus beside a natural waterfall.'),
    ('Death Park', 'First of its kind in the world, designed to remind visitors of mortality.'),
    ('Buddha Mandir', 'One of the most serene and sacred spaces on the grounds.'),
    ('Ramana Maharshi Corner', 'A quiet corner for contemplation.'),
    ('Nalanda', 'A forest sanctuary for learning and community gathering.'),
    ('Sujata Kitchen', 'Serves three vegetarian sattvik meals a day.'),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('The Ashram')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: AppColors.maroon,
              borderRadius: BorderRadius.circular(18),
            ),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Nagarjun Forest, Kathmandu',
                  style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 18),
                ),
                SizedBox(height: 8),
                Text(
                  '"A meditative commune to preserve and share the teachings '
                  'of Osho" — an energetic field cultivated over decades to '
                  'support the blossoming of human consciousness.',
                  style: TextStyle(color: Colors.white70, height: 1.4),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          const SectionHeader(title: 'The Setting'),
          const SizedBox(height: 10),
          Text(
            'The commune sits within the ancient Nagarjun reserved forest, '
            'where "the air is thick with prana," and mountain streams '
            '"act as a constant reminder of life\'s fluid, ever-changing '
            'nature." Its design seeks to erase the boundary between the '
            'inner and outer worlds.',
            style: Theme.of(context).textTheme.bodyLarge,
          ),
          const SizedBox(height: 22),
          const SectionHeader(title: 'Eight Sacred Spaces'),
          const SizedBox(height: 10),
          for (final space in _spaces)
            Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: Card(
                child: Padding(
                  padding: const EdgeInsets.all(14),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Icon(Icons.spa_outlined, color: AppColors.maroon, size: 20),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(space.$1, style: Theme.of(context).textTheme.titleMedium),
                            const SizedBox(height: 3),
                            Text(space.$2, style: Theme.of(context).textTheme.bodyMedium),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          const SizedBox(height: 8),
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: AppColors.gold.withValues(alpha: 0.15),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Text(
              'Mission: to create an environment where the contemporary '
              'person can unburden themselves, discover their inner '
              'silence, and celebrate life.',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: AppColors.maroonDark,
                    fontWeight: FontWeight.w600,
                  ),
            ),
          ),
        ],
      ),
    );
  }
}
