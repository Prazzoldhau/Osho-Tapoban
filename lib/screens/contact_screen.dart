import 'package:flutter/material.dart';
import '../services/contact_service.dart';
import '../theme/app_theme.dart';

class ContactScreen extends StatelessWidget {
  const ContactScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Contact')),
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
                  'Osho Tapoban',
                  style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 4),
                Text(
                  'Nagarjun Forest, Kathmandu, Nepal',
                  style: TextStyle(color: Colors.white70),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          _ContactTile(
            icon: Icons.call_outlined,
            label: 'Phone / Reception',
            value: ContactInfo.phone,
            onTap: () => ContactService.call(),
          ),
          _ContactTile(
            icon: Icons.chat_outlined,
            label: 'WhatsApp',
            value: '+${ContactInfo.whatsappNumber}',
            onTap: () => ContactService.whatsApp(
              message: "Namaste, I'd like to get in touch with Osho Tapoban.",
            ),
          ),
          _ContactTile(
            icon: Icons.mail_outline,
            label: 'General inquiries',
            value: ContactInfo.generalEmail,
            onTap: () => ContactService.email(subject: 'Inquiry from the Osho Tapoban app'),
          ),
          _ContactTile(
            icon: Icons.hotel_outlined,
            label: 'Bookings',
            value: ContactInfo.bookingEmail,
            onTap: () => ContactService.email(
              to: ContactInfo.bookingEmail,
              subject: 'Booking inquiry',
            ),
          ),
          _ContactTile(
            icon: Icons.play_circle_outline,
            label: 'Tapoban Music (YouTube)',
            value: 'youtube.com/@TapobanMusic',
            onTap: () => ContactService.openUrl('https://www.youtube.com/@TapobanMusic'),
          ),
          _ContactTile(
            icon: Icons.language,
            label: 'Website',
            value: 'tapoban.com',
            onTap: () => ContactService.openUrl('https://www.tapoban.com/en'),
          ),
        ],
      ),
    );
  }
}

class _ContactTile extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final VoidCallback onTap;

  const _ContactTile({
    required this.icon,
    required this.label,
    required this.value,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: AppColors.maroon.withValues(alpha: 0.1),
          child: Icon(icon, color: AppColors.maroon),
        ),
        title: Text(label, style: const TextStyle(fontWeight: FontWeight.w600)),
        subtitle: Text(value),
        trailing: const Icon(Icons.chevron_right, color: AppColors.inkSoft),
        onTap: onTap,
      ),
    );
  }
}
