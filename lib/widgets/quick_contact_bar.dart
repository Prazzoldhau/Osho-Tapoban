import 'package:flutter/material.dart';
import '../services/contact_service.dart';
import '../theme/app_theme.dart';

/// One-tap Call / WhatsApp / Email bar. Placed on program detail screens and
/// the Contact screen since real booking on tapoban.com happens through
/// these channels, not an in-app checkout.
class QuickContactBar extends StatelessWidget {
  final String? whatsAppMessage;
  final String? emailSubject;
  final String? emailBody;

  const QuickContactBar({
    super.key,
    this.whatsAppMessage,
    this.emailSubject,
    this.emailBody,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: _ContactAction(
            icon: Icons.call,
            label: 'Call',
            onTap: () => ContactService.call(),
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: _ContactAction(
            icon: Icons.chat,
            label: 'WhatsApp',
            onTap: () => ContactService.whatsApp(
              message: whatsAppMessage ?? '',
            ),
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: _ContactAction(
            icon: Icons.email_outlined,
            label: 'Email',
            onTap: () => ContactService.email(
              subject: emailSubject ?? '',
              body: emailBody ?? '',
            ),
          ),
        ),
      ],
    );
  }
}

class _ContactAction extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  const _ContactAction({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.maroon.withValues(alpha: 0.06),
      borderRadius: BorderRadius.circular(14),
      child: InkWell(
        borderRadius: BorderRadius.circular(14),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 12),
          child: Column(
            children: [
              Icon(icon, color: AppColors.maroon, size: 22),
              const SizedBox(height: 4),
              Text(
                label,
                style: const TextStyle(
                  color: AppColors.maroon,
                  fontWeight: FontWeight.w600,
                  fontSize: 12.5,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
