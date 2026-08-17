import 'package:flutter/material.dart';
import '../services/contact_service.dart';
import '../theme/app_theme.dart';

class _Faq {
  final String question;
  final String? answer;
  const _Faq(this.question, [this.answer]);
}

/// Mirrors the FAQ list on tapoban.com/en/faq. Most of those questions are
/// posted on the live site without an answer yet — rather than invent one,
/// unanswered items get a one-tap way to ask the ashram directly.
class FaqScreen extends StatelessWidget {
  const FaqScreen({super.key});

  static const _faqs = [
    _Faq(
      'What is Osho?',
      'Osho Tapoban describes him as "a contemporary enlightened master who '
          'has revived the essence of spirituality for modern seekers," '
          'offering a path that combines worldly engagement with inner peace.',
    ),
    _Faq(
      'What food is offered during a stay?',
      'The commune\'s Sujata Kitchen serves three vegetarian sattvik meals '
          'a day.',
    ),
    _Faq('What is Osho Tapoban?'),
    _Faq('What activities happen at the facility?'),
    _Faq('Who can participate in meditation programs?'),
    _Faq('What program durations are available?'),
    _Faq('Where can I get robes for a residential camp?'),
    _Faq('What should I pack for a residential camp?'),
    _Faq('How do I book a program or a stay?'),
    _Faq('Can Osho Tapoban help with depression, psychological conditions, or addiction?'),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('FAQ')),
      body: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: _faqs.length,
        separatorBuilder: (_, __) => const SizedBox(height: 10),
        itemBuilder: (context, index) {
          final faq = _faqs[index];
          return Card(
            clipBehavior: Clip.antiAlias,
            child: Theme(
              data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
              child: ExpansionTile(
                iconColor: AppColors.maroon,
                collapsedIconColor: AppColors.maroon,
                title: Text(
                  faq.question,
                  style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14.5),
                ),
                childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                children: [
                  if (faq.answer != null)
                    Text(faq.answer!, style: Theme.of(context).textTheme.bodyMedium)
                  else
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Not published on the website yet — ask the '
                          'ashram directly and we\'ll get you an answer.',
                          style: Theme.of(context).textTheme.bodyMedium,
                        ),
                        const SizedBox(height: 10),
                        Wrap(
                          spacing: 8,
                          children: [
                            OutlinedButton.icon(
                              onPressed: () => ContactService.whatsApp(
                                message: 'Namaste, I have a question: ${faq.question}',
                              ),
                              icon: const Icon(Icons.chat, size: 16),
                              label: const Text('Ask via WhatsApp'),
                              style: OutlinedButton.styleFrom(
                                minimumSize: Size.zero,
                                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                              ),
                            ),
                            OutlinedButton.icon(
                              onPressed: () => ContactService.email(
                                subject: 'Question: ${faq.question}',
                              ),
                              icon: const Icon(Icons.email_outlined, size: 16),
                              label: const Text('Ask via Email'),
                              style: OutlinedButton.styleFrom(
                                minimumSize: Size.zero,
                                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
