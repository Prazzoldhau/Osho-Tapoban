import 'package:flutter/material.dart';
import '../models/program.dart';
import '../services/contact_service.dart';
import '../services/notification_service.dart';
import '../theme/app_theme.dart';
import '../widgets/quick_contact_bar.dart';

class ProgramDetailScreen extends StatefulWidget {
  final Program program;
  const ProgramDetailScreen({super.key, required this.program});

  @override
  State<ProgramDetailScreen> createState() => _ProgramDetailScreenState();
}

class _ProgramDetailScreenState extends State<ProgramDetailScreen> {
  bool _reminderSet = false;

  Future<void> _toggleReminder() async {
    final program = widget.program;
    final id = NotificationService.idFor(program.id);
    if (_reminderSet) {
      await NotificationService.instance.cancelReminder(id);
      setState(() => _reminderSet = false);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Reminder cancelled.')),
        );
      }
      return;
    }

    // Remind a day before the program starts, at 9 AM local time.
    final reminderTime = DateTime(
      program.startDate.year,
      program.startDate.month,
      program.startDate.day - 1,
      9,
    );
    await NotificationService.instance.scheduleReminder(
      id: id,
      title: program.title,
      body: '${program.title} begins tomorrow at Osho Tapoban.',
      scheduledDate: reminderTime,
    );
    setState(() => _reminderSet = true);
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("You'll be reminded a day before it begins.")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final program = widget.program;
    return Scaffold(
      appBar: AppBar(title: Text(program.title)),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(
                        program.isOnline ? Icons.videocam_outlined : Icons.calendar_today_outlined,
                        color: AppColors.maroon,
                        size: 18,
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          program.dateRangeLabel,
                          style: const TextStyle(fontWeight: FontWeight.w600),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Row(
                    children: [
                      const Icon(Icons.timelapse, color: AppColors.inkSoft, size: 18),
                      const SizedBox(width: 8),
                      Text(program.durationLabel,
                          style: const TextStyle(color: AppColors.inkSoft)),
                      if (program.arrivalNote != null) ...[
                        const Text(' · ', style: TextStyle(color: AppColors.inkSoft)),
                        Text(program.arrivalNote!,
                            style: const TextStyle(color: AppColors.inkSoft)),
                      ],
                    ],
                  ),
                  if (program.facilitator != null) ...[
                    const SizedBox(height: 6),
                    Row(
                      children: [
                        const Icon(Icons.person_outline, color: AppColors.inkSoft, size: 18),
                        const SizedBox(width: 8),
                        Text('Facilitated by ${program.facilitator}',
                            style: const TextStyle(color: AppColors.inkSoft)),
                      ],
                    ),
                  ],
                  if (program.priceLabel != null) ...[
                    const SizedBox(height: 6),
                    Row(
                      children: [
                        const Icon(Icons.sell_outlined, color: AppColors.inkSoft, size: 18),
                        const SizedBox(width: 8),
                        Text(program.priceLabel!,
                            style: const TextStyle(color: AppColors.inkSoft)),
                      ],
                    ),
                  ],
                ],
              ),
            ),
          ),
          const SizedBox(height: 20),
          Text('About this program', style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 8),
          Text(program.summary, style: Theme.of(context).textTheme.bodyLarge),
          if (program.highlights.isNotEmpty) ...[
            const SizedBox(height: 16),
            for (final h in program.highlights)
              Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Icon(Icons.circle, size: 6, color: AppColors.maroon),
                    const SizedBox(width: 10),
                    Expanded(child: Text(h, style: Theme.of(context).textTheme.bodyMedium)),
                  ],
                ),
              ),
          ],
          if (program.registrationNote != null) ...[
            const SizedBox(height: 8),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: AppColors.gold.withValues(alpha: 0.15),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                children: [
                  const Icon(Icons.info_outline, size: 18, color: AppColors.maroonDark),
                  const SizedBox(width: 8),
                  Expanded(child: Text(program.registrationNote!, style: const TextStyle(fontSize: 13))),
                ],
              ),
            ),
          ],
          const SizedBox(height: 24),
          OutlinedButton.icon(
            onPressed: _toggleReminder,
            icon: Icon(_reminderSet ? Icons.notifications_active : Icons.notifications_none),
            label: Text(_reminderSet ? 'Reminder set — tap to cancel' : 'Remind me before it starts'),
          ),
          const SizedBox(height: 12),
          if (program.isOnline)
            ElevatedButton.icon(
              onPressed: () => ContactService.openUrl('https://bit.ly/SatsangNirvanaPaypal'),
              icon: const Icon(Icons.open_in_new),
              label: const Text('Register & Pay Online'),
            )
          else
            ElevatedButton.icon(
              onPressed: () => ContactService.whatsApp(
                message: "Namaste, I'd like to book ${program.title} "
                    "(${program.dateRangeLabel}).",
              ),
              icon: const Icon(Icons.chat),
              label: const Text('Book via WhatsApp'),
            ),
          const SizedBox(height: 20),
          Text('Reach the ashram', style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 10),
          QuickContactBar(
            whatsAppMessage: "Namaste, I have a question about ${program.title}.",
            emailSubject: 'Question about ${program.title}',
          ),
        ],
      ),
    );
  }
}
