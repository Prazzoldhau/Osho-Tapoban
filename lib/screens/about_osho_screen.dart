import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../widgets/section_header.dart';

class AboutOshoScreen extends StatelessWidget {
  const AboutOshoScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('About Osho')),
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
            child: const Text(
              '"A contemporary enlightened master who has revived the '
              'essence of spirituality for modern seekers."',
              style: TextStyle(
                color: Colors.white,
                fontSize: 17,
                fontWeight: FontWeight.w600,
                fontStyle: FontStyle.italic,
                height: 1.4,
              ),
            ),
          ),
          const SizedBox(height: 20),
          const SectionHeader(title: 'Osho\'s Teaching'),
          const SizedBox(height: 10),
          Text(
            'Osho Tapoban describes Osho as standing within a lineage of '
            'great teachers, offering a philosophy that combines worldly '
            'engagement with inner peace — a path that does not ask '
            'seekers to renounce the world, but to be fully in it while '
            'staying rooted in awareness.',
            style: Theme.of(context).textTheme.bodyLarge,
          ),
          const SizedBox(height: 14),
          Text(
            'That path is supported by what the commune describes as '
            '"600 unparalleled scientific meditation techniques" — active, '
            'physical methods designed for the modern, restless mind, '
            'rather than only the classical stillness-first techniques of '
            'older traditions.',
            style: Theme.of(context).textTheme.bodyLarge,
          ),
          const SizedBox(height: 20),
          const SectionHeader(title: 'Osho at Tapoban'),
          const SizedBox(height: 10),
          Text(
            'Osho Tapoban was founded as a meditative commune to preserve '
            'and share these teachings from its home in the Nagarjun '
            'Forest. During Shaktipat gatherings, Swami Anand Arun is '
            'described as becoming "a medium of our Master to shower his '
            'loving spiritual energy" onto participants — the living '
            'thread connecting the commune\'s daily practice back to Osho.',
            style: Theme.of(context).textTheme.bodyLarge,
          ),
          const SizedBox(height: 24),
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: AppColors.maroon.withValues(alpha: 0.1)),
            ),
            child: Row(
              children: [
                const Icon(Icons.menu_book_outlined, color: AppColors.maroon),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    'A monthly magazine, books, audio discourses and '
                    'meditation music from the commune are also available '
                    'through Osho Tapoban directly.',
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
