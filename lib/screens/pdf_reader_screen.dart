import 'package:flutter/material.dart';
import 'package:pdfx/pdfx.dart';
import '../models/book.dart';

/// Page-by-page PDF reader. Point [Book.pdfAssetPath] at any bundled PDF
/// (declared under `assets/books/` in pubspec.yaml) and it opens here —
/// nothing else in the app needs to change when the real book arrives.
class PdfReaderScreen extends StatefulWidget {
  final Book book;
  const PdfReaderScreen({super.key, required this.book});

  @override
  State<PdfReaderScreen> createState() => _PdfReaderScreenState();
}

class _PdfReaderScreenState extends State<PdfReaderScreen> {
  late final PdfController _controller;

  @override
  void initState() {
    super.initState();
    _controller = PdfController(
      document: PdfDocument.openAsset(widget.book.pdfAssetPath!),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black87,
      appBar: AppBar(
        title: Text(widget.book.title, overflow: TextOverflow.ellipsis),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: Center(
              child: PdfPageNumber(
                controller: _controller,
                builder: (context, loadingState, page, pagesCount) => Text(
                  pagesCount != null ? '$page / $pagesCount' : '…',
                  style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w600),
                ),
              ),
            ),
          ),
        ],
      ),
      body: PdfView(
        controller: _controller,
        scrollDirection: Axis.horizontal,
        backgroundDecoration: const BoxDecoration(color: Colors.black87),
      ),
    );
  }
}
