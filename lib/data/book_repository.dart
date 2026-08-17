import '../models/book.dart';

/// Source of truth for the Books library.
///
/// Static for now, same as [ProgramRepository] — swap the body of
/// [fetchBooks] for a real API call later without touching any screen.
class BookRepository {
  const BookRepository();

  Future<List<Book>> fetchBooks() async {
    await Future.delayed(const Duration(milliseconds: 100));
    return _books;
  }
}

final List<Book> _books = [
  const Book(
    id: 'mystic-and-miracles',
    title: 'Mystic & Miracles',
    author: 'Swami Anand Arun',
    description:
        'An exploration into the unknown dimensions of spiritual '
        'experience — featured on tapoban.com/en. The site doesn\'t '
        'publish the manuscript online, so this opens a placeholder that '
        'shows how the in-app reader will work once the real file is '
        'added.',
    pdfAssetPath: 'assets/books/mystic-and-miracles-sample.pdf',
    tag: 'Sample PDF',
  ),
];
