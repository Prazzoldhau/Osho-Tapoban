/// A book/discourse available in the in-app reader.
///
/// [pdfAssetPath] is nullable on purpose: tapoban.com itself doesn't
/// publish any book content online, so real titles start out with no file
/// and a "Coming soon" state until a real PDF is supplied and dropped into
/// `assets/books/`.
class Book {
  final String id;
  final String title;
  final String author;
  final String description;
  final String? pdfAssetPath;
  final String? tag;

  const Book({
    required this.id,
    required this.title,
    required this.author,
    required this.description,
    this.pdfAssetPath,
    this.tag,
  });

  bool get isReadable => pdfAssetPath != null;
}
