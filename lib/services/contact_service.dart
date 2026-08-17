import 'package:url_launcher/url_launcher.dart';

/// Real contact channels published on tapoban.com/en, wrapped as one-tap
/// actions. Booking a stay is not self-serve on the site today — visitors
/// call, WhatsApp, or email reception — so this app mirrors that instead of
/// pretending there is a checkout flow that doesn't exist yet.
class ContactInfo {
  ContactInfo._();

  static const String phone = '+9771 5112012';
  static const String whatsappNumber = '9779847807082'; // no leading +
  static const String generalEmail = 'osho.tapoban@gmail.com';
  static const String bookingEmail = 'info@tapoban.com';
}

class ContactService {
  ContactService._();

  static Future<bool> call([String number = ContactInfo.phone]) {
    final cleaned = number.replaceAll(RegExp(r'[^0-9+]'), '');
    return _launch(Uri(scheme: 'tel', path: cleaned));
  }

  static Future<bool> whatsApp({
    String number = ContactInfo.whatsappNumber,
    String message = '',
  }) {
    final uri = Uri.https('wa.me', '/$number', {
      if (message.isNotEmpty) 'text': message,
    });
    return _launch(uri);
  }

  static Future<bool> email({
    String to = ContactInfo.generalEmail,
    String subject = '',
    String body = '',
  }) {
    final uri = Uri(
      scheme: 'mailto',
      path: to,
      query: _encodeQuery({
        if (subject.isNotEmpty) 'subject': subject,
        if (body.isNotEmpty) 'body': body,
      }),
    );
    return _launch(uri);
  }

  static Future<bool> openUrl(String url) => _launch(Uri.parse(url));

  static String _encodeQuery(Map<String, String> params) {
    return params.entries
        .map((e) =>
            '${Uri.encodeComponent(e.key)}=${Uri.encodeComponent(e.value)}')
        .join('&');
  }

  static Future<bool> _launch(Uri uri) {
    return launchUrl(uri, mode: LaunchMode.externalApplication);
  }
}
