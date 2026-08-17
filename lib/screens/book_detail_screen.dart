import 'package:flutter/material.dart';
import '../models/book.dart';
import '../theme/app_theme.dart';
import '../widgets/quick_contact_bar.dart';
import 'pdf_reader_screen.dart';

class BookDetailScreen extends StatelessWidget {
  final Book book;
  const BookDetailScreen({super.key, required this.book});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(book.title)),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Center(
            child: Container(
              width: 140,
              height: 190,
              decoration: BoxDecoration(
                color: AppColors.maroon,
                borderRadius: BorderRadius.circular(14),
                boxShadow: [
                  BoxShadow(
                    color: AppColors.maroon.withValues(alpha: 0.25),
                    blurRadius: 18,
                    offset: const Offset(0, 10),
                  ),
                ],
              ),
              child: const Icon(Icons.menu_book, color: Colors.white, size: 54),
            ),
          ),
          const SizedBox(height: 20),
          Text(
            book.title,
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.headlineMedium,
          ),
          const SizedBox(height: 4),
          Text(
            'by ${book.author}',
            textAlign: TextAlign.center,
            style: const TextStyle(color: AppColors.inkSoft, fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 20),
          Text('About this book', style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 8),
          Text(book.description, style: Theme.of(context).textTheme.bodyLarge),
          const SizedBox(height: 24),
          if (book.isReadable)
            ElevatedButton.icon(
              onPressed: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => PdfReaderScreen(book: book)),
              ),
              icon: const Icon(Icons.menu_book),
              label: const Text('Read Now'),
            )
          else ...[
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: AppColors.maroon.withValues(alpha: 0.06),
                borderRadius: BorderRadius.circular(14),
              ),
              child: const Row(
                children: [
                  Icon(Icons.hourglass_empty, color: AppColors.maroon),
                  SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      'This title isn\'t available to read in the app yet.',
                      style: TextStyle(color: AppColors.maroonDark, fontWeight: FontWeight.w600),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            Text('Ask about this book', style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 10),
            QuickContactBar(
              whatsAppMessage: "Namaste, I'd like to know more about \"${book.title}\".",
              emailSubject: 'Question about "${book.title}"',
            ),
          ],
        ],
      ),
    );
  }
}
