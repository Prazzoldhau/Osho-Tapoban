import 'package:flutter/material.dart';
import '../data/program_repository.dart';
import '../models/program.dart';
import '../theme/app_theme.dart';
import '../widgets/app_drawer.dart';
import '../widgets/program_card.dart';
import '../widgets/quick_contact_bar.dart';
import '../widgets/section_header.dart';
import 'about_osho_screen.dart';
import 'ashram_screen.dart';
import 'book_screen.dart';
import 'books_screen.dart';
import 'faq_screen.dart';
import 'program_detail_screen.dart';
import 'programs_screen.dart';
import 'swami_anand_arun_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final _repo = const ProgramRepository();
  late final Future<List<Program>> _future = _repo.fetchPrograms();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Osho Tapoban')),
      drawer: const AppDrawer(),
      body: RefreshIndicator(
        color: AppColors.maroon,
        onRefresh: () async => setState(() {}),
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 32),
          children: [
            _Hero(onBeginJourney: () {
              Navigator.push(context,
                  MaterialPageRoute(builder: (_) => const ProgramsScreen()));
            }),
            const SizedBox(height: 24),
            const SectionHeader(title: 'Explore'),
            const SizedBox(height: 12),
            _QuickNavGrid(),
            const SizedBox(height: 28),
            SectionHeader(
              title: 'Upcoming Programs',
              actionLabel: 'See all',
              onAction: () => Navigator.push(context,
                  MaterialPageRoute(builder: (_) => const ProgramsScreen())),
            ),
            const SizedBox(height: 12),
            FutureBuilder<List<Program>>(
              future: _future,
              builder: (context, snapshot) {
                if (!snapshot.hasData) {
                  return const Padding(
                    padding: EdgeInsets.symmetric(vertical: 24),
                    child: Center(
                      child: CircularProgressIndicator(color: AppColors.maroon),
                    ),
                  );
                }
                final upcoming = snapshot.data!.where((p) => p.isUpcoming).take(3).toList();
                if (upcoming.isEmpty) {
                  return const Text('No upcoming programs listed right now.');
                }
                return Column(
                  children: [
                    for (final program in upcoming) ...[
                      ProgramCard(
                        program: program,
                        onTap: () => Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => ProgramDetailScreen(program: program),
                          ),
                        ),
                      ),
                      const SizedBox(height: 10),
                    ],
                  ],
                );
              },
            ),
            const SizedBox(height: 28),
            const SectionHeader(title: 'Reach the Ashram'),
            const SizedBox(height: 12),
            const Card(
              child: Padding(
                padding: EdgeInsets.all(16),
                child: QuickContactBar(
                  whatsAppMessage: "Namaste, I'd like to know more about Osho Tapoban.",
                  emailSubject: 'Inquiry from the Osho Tapoban app',
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Hero extends StatelessWidget {
  final VoidCallback onBeginJourney;
  const _Hero({required this.onBeginJourney});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [AppColors.maroon, AppColors.maroonDark],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(22),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(Icons.self_improvement, color: AppColors.gold, size: 34),
          const SizedBox(height: 14),
          const Text(
            'A meditative commune in the\nheart of Nagarjun Forest',
            style: TextStyle(
              color: Colors.white,
              fontSize: 21,
              fontWeight: FontWeight.bold,
              height: 1.3,
            ),
          ),
          const SizedBox(height: 10),
          Text(
            'An energetic field cultivated over decades to support the '
            'blossoming of human consciousness — guided by Swami Anand Arun.',
            style: TextStyle(color: Colors.white.withValues(alpha: 0.85), height: 1.4),
          ),
          const SizedBox(height: 18),
          ElevatedButton.icon(
            onPressed: onBeginJourney,
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.gold,
              foregroundColor: AppColors.maroonDark,
              minimumSize: const Size(double.infinity, 50),
            ),
            icon: const Icon(Icons.arrow_forward),
            label: const Text('Begin Your Journey'),
          ),
        ],
      ),
    );
  }
}

class _QuickNavGrid extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final items = <_NavItem>[
      _NavItem(Icons.park_outlined, 'The Ashram', (c) => const AshramScreen()),
      _NavItem(Icons.auto_awesome_outlined, 'About Osho', (c) => const AboutOshoScreen()),
      _NavItem(Icons.person_outline, 'Swami Anand Arun', (c) => const SwamiAnandArunScreen()),
      _NavItem(Icons.event_outlined, 'Programs', (c) => const ProgramsScreen()),
      _NavItem(Icons.menu_book_outlined, 'Books', (c) => const BooksScreen()),
      _NavItem(Icons.hotel_outlined, 'Book a Visit', (c) => const BookScreen()),
      _NavItem(Icons.help_outline, 'FAQ', (c) => const FaqScreen()),
    ];
    return GridView.count(
      crossAxisCount: 3,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      mainAxisSpacing: 10,
      crossAxisSpacing: 10,
      childAspectRatio: 0.95,
      children: [
        for (final item in items)
          Material(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            child: InkWell(
              borderRadius: BorderRadius.circular(16),
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(builder: item.builder),
              ),
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: AppColors.maroon.withValues(alpha: 0.08)),
                ),
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 12),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(item.icon, color: AppColors.maroon, size: 26),
                    const SizedBox(height: 8),
                    Text(
                      item.label,
                      textAlign: TextAlign.center,
                      style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
                    ),
                  ],
                ),
              ),
            ),
          ),
      ],
    );
  }
}

class _NavItem {
  final IconData icon;
  final String label;
  final Widget Function(BuildContext) builder;
  _NavItem(this.icon, this.label, this.builder);
}
