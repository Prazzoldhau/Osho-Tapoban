import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../widgets/quick_contact_bar.dart';
import '../widgets/section_header.dart';

class SwamiAnandArunScreen extends StatelessWidget {
  const SwamiAnandArunScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Swami Anand Arun')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Row(
            children: [
              Container(
                width: 72,
                height: 72,
                decoration: BoxDecoration(
                  color: AppColors.maroon,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Icon(Icons.self_improvement, color: Colors.white, size: 36),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Swami Anand Arun', style: Theme.of(context).textTheme.headlineMedium),
                    const SizedBox(height: 4),
                    const Text(
                      'Bodhisattva · Founder-Guide, Osho Tapoban',
                      style: TextStyle(color: AppColors.inkSoft, fontWeight: FontWeight.w600),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 22),
          const SectionHeader(title: 'Background'),
          const SizedBox(height: 10),
          Text(
            'Swami Anand Arun has been meditating for over 50 years and is '
            'referred to within the commune as a Bodhisattva. He leads the '
            'life and daily rhythm of Osho Tapoban in the Nagarjun Forest, '
            'and is the primary guide connecting visitors to Osho\'s '
            'teachings today.',
            style: Theme.of(context).textTheme.bodyLarge,
          ),
          const SizedBox(height: 20),
          const SectionHeader(title: 'Satsang & Shaktipat'),
          const SizedBox(height: 10),
          Text(
            'He leads the monthly online Satsang — a live gathering of '
            'group meditation, spiritual Q&A, and Shaktipat, an energy '
            'transmission in which he is described as becoming "a medium '
            'of our Master to shower his loving spiritual energy" on '
            'participants joining from around the world.',
            style: Theme.of(context).textTheme.bodyLarge,
          ),
          const SizedBox(height: 20),
          const SectionHeader(title: 'Writing'),
          const SizedBox(height: 10),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Row(
                children: [
                  const Icon(Icons.menu_book_outlined, color: AppColors.maroon, size: 28),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      'Author of a featured book: "An exploration into the '
                      'unknown dimensions of spiritual experience."',
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 24),
          Text('Join a Satsang', style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 10),
          const QuickContactBar(
            whatsAppMessage: "Namaste, I'd like to know about the next Satsang with Swami Anand Arun.",
            emailSubject: 'Satsang inquiry',
          ),
        ],
      ),
    );
  }
}
