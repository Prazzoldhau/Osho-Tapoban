import 'package:flutter/material.dart';
import '../screens/about_osho_screen.dart';
import '../screens/ashram_screen.dart';
import '../screens/book_screen.dart';
import '../screens/books_screen.dart';
import '../screens/contact_screen.dart';
import '../screens/faq_screen.dart';
import '../screens/home_screen.dart';
import '../screens/programs_screen.dart';
import '../screens/swami_anand_arun_screen.dart';
import '../theme/app_theme.dart';

class AppDrawer extends StatelessWidget {
  const AppDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: AppColors.cream,
      child: SafeArea(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            Container(
              padding: const EdgeInsets.fromLTRB(20, 28, 20, 20),
              color: AppColors.maroon,
              child: Row(
                children: [
                  const CircleAvatar(
                    radius: 22,
                    backgroundColor: Colors.white,
                    backgroundImage: AssetImage('assets/icon/icon.png'),
                  ),
                  const SizedBox(width: 12),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: const [
                      Text(
                        'Osho Tapoban',
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 17,
                        ),
                      ),
                      Text(
                        'Nagarjun Forest, Kathmandu',
                        style: TextStyle(color: Colors.white70, fontSize: 12),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            _tile(context, Icons.home_outlined, 'Home', const HomeScreen()),
            _tile(context, Icons.park_outlined, 'The Ashram', const AshramScreen()),
            _tile(context, Icons.auto_awesome_outlined, 'About Osho', const AboutOshoScreen()),
            _tile(context, Icons.person_outline, 'Swami Anand Arun', const SwamiAnandArunScreen()),
            _tile(context, Icons.event_outlined, 'Programs', const ProgramsScreen()),
            _tile(context, Icons.menu_book_outlined, 'Books', const BooksScreen()),
            _tile(context, Icons.hotel_outlined, 'Book a Visit', const BookScreen()),
            _tile(context, Icons.help_outline, 'FAQ', const FaqScreen()),
            _tile(context, Icons.mail_outline, 'Contact', const ContactScreen()),
          ],
        ),
      ),
    );
  }

  Widget _tile(BuildContext context, IconData icon, String label, Widget screen) {
    return ListTile(
      leading: Icon(icon, color: AppColors.maroon),
      title: Text(label, style: const TextStyle(fontWeight: FontWeight.w500)),
      onTap: () {
        Navigator.pop(context);
        Navigator.push(context, MaterialPageRoute(builder: (_) => screen));
      },
    );
  }
}
