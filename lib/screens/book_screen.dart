import 'package:flutter/material.dart';
import '../services/contact_service.dart';
import '../theme/app_theme.dart';

/// Osho Tapoban doesn't take bookings through a checkout online — reception
/// confirms availability and shares the "contribution" (price) directly.
/// This screen collects the same details their own booking form asks for,
/// then hands the request to WhatsApp or email so nothing gets lost and the
/// visitor doesn't have to retype it once a real API exists.
class BookScreen extends StatefulWidget {
  const BookScreen({super.key});

  @override
  State<BookScreen> createState() => _BookScreenState();
}

class _BookScreenState extends State<BookScreen> {
  final _formKey = GlobalKey<FormState>();
  final _name = TextEditingController();
  final _email = TextEditingController();
  final _phone = TextEditingController();
  final _country = TextEditingController();
  final _guests = TextEditingController(text: '1');
  final _purpose = TextEditingController();

  DateTime? _checkIn;
  DateTime? _checkOut;
  String _roomType = 'Single Room';

  static const _roomTypes = [
    'Single Room',
    'Double Room',
    'Triple Room',
    'Deluxe',
    'Executive Deluxe',
    'Suite',
  ];

  @override
  void dispose() {
    _name.dispose();
    _email.dispose();
    _phone.dispose();
    _country.dispose();
    _guests.dispose();
    _purpose.dispose();
    super.dispose();
  }

  Future<void> _pickDate({required bool isCheckIn}) async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: (isCheckIn ? _checkIn : _checkOut) ?? now,
      firstDate: now,
      lastDate: DateTime(now.year + 2),
    );
    if (picked == null) return;
    setState(() {
      if (isCheckIn) {
        _checkIn = picked;
      } else {
        _checkOut = picked;
      }
    });
  }

  String _fmt(DateTime? d) {
    if (d == null) return 'Select date';
    return '${d.day}/${d.month}/${d.year}';
  }

  String _buildMessage() {
    final buffer = StringBuffer()
      ..writeln('Namaste, I would like to book a stay at Osho Tapoban.')
      ..writeln()
      ..writeln('Name: ${_name.text}')
      ..writeln('Email: ${_email.text}')
      ..writeln('Phone: ${_phone.text}')
      ..writeln('Country: ${_country.text}')
      ..writeln('Room type: $_roomType')
      ..writeln('Guests: ${_guests.text}')
      ..writeln('Check-in: ${_fmt(_checkIn)}')
      ..writeln('Check-out: ${_fmt(_checkOut)}');
    if (_purpose.text.trim().isNotEmpty) {
      buffer
        ..writeln()
        ..writeln('Purpose of stay / special requests: ${_purpose.text}');
    }
    return buffer.toString();
  }

  bool _validate() {
    if (!_formKey.currentState!.validate()) return false;
    if (_checkIn == null || _checkOut == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please select check-in and check-out dates.')),
      );
      return false;
    }
    if (_checkOut!.isBefore(_checkIn!)) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Check-out must be after check-in.')),
      );
      return false;
    }
    return true;
  }

  void _sendViaWhatsApp() {
    if (!_validate()) return;
    ContactService.whatsApp(message: _buildMessage());
  }

  void _sendViaEmail() {
    if (!_validate()) return;
    ContactService.email(
      to: ContactInfo.bookingEmail,
      subject: 'Booking request — Osho Tapoban',
      body: _buildMessage(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Book a Visit')),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: AppColors.gold.withValues(alpha: 0.15),
                borderRadius: BorderRadius.circular(14),
              ),
              child: const Row(
                children: [
                  Icon(Icons.info_outline, color: AppColors.maroonDark),
                  SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      'Contributions (pricing) aren\'t shown online — '
                      'reception shares your rate for the dates, group '
                      'size and event once they confirm availability.',
                      style: TextStyle(fontSize: 13, color: AppColors.maroonDark),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            TextFormField(
              controller: _name,
              decoration: const InputDecoration(labelText: 'Full name'),
              validator: (v) => (v == null || v.trim().isEmpty) ? 'Required' : null,
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _email,
              keyboardType: TextInputType.emailAddress,
              decoration: const InputDecoration(labelText: 'Email'),
              validator: (v) => (v == null || v.trim().isEmpty) ? 'Required' : null,
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _phone,
              keyboardType: TextInputType.phone,
              decoration: const InputDecoration(labelText: 'Phone (with country code)'),
              validator: (v) => (v == null || v.trim().isEmpty) ? 'Required' : null,
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _country,
              decoration: const InputDecoration(labelText: 'Country'),
            ),
            const SizedBox(height: 12),
            DropdownButtonFormField<String>(
              value: _roomType,
              decoration: const InputDecoration(labelText: 'Room type'),
              items: [
                for (final r in _roomTypes) DropdownMenuItem(value: r, child: Text(r)),
              ],
              onChanged: (v) => setState(() => _roomType = v ?? _roomType),
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _guests,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: 'Number of guests'),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () => _pickDate(isCheckIn: true),
                    icon: const Icon(Icons.calendar_today, size: 18),
                    label: Text('In: ${_fmt(_checkIn)}'),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () => _pickDate(isCheckIn: false),
                    icon: const Icon(Icons.calendar_today, size: 18),
                    label: Text('Out: ${_fmt(_checkOut)}'),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _purpose,
              maxLines: 3,
              decoration: const InputDecoration(
                labelText: 'Purpose of stay / special requests',
              ),
            ),
            const SizedBox(height: 24),
            ElevatedButton.icon(
              onPressed: _sendViaWhatsApp,
              icon: const Icon(Icons.chat),
              label: const Text('Send Request via WhatsApp'),
            ),
            const SizedBox(height: 10),
            OutlinedButton.icon(
              onPressed: _sendViaEmail,
              icon: const Icon(Icons.email_outlined),
              label: const Text('Send Request via Email'),
            ),
            const SizedBox(height: 8),
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 8),
              child: Text(
                'This opens WhatsApp or your email app with the details '
                'filled in — reception replies directly to confirm your '
                'stay. In-app booking is on its way.',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 12, color: AppColors.inkSoft),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
