/// A single program/event/retreat run by Osho Tapoban.
///
/// This is populated from static data today (see `data/program_repository.dart`)
/// but is shaped so a future `ProgramRepository` implementation can fill it
/// from a real API without changing any screen code.
class Program {
  final String id;
  final String title;
  final ProgramCategory category;
  final DateTime startDate;
  final DateTime endDate;
  final String? arrivalNote;
  final String durationLabel;
  final String? facilitator;
  final String? priceLabel;
  final bool isOnline;
  final String summary;
  final List<String> highlights;
  final String? registrationNote;

  const Program({
    required this.id,
    required this.title,
    required this.category,
    required this.startDate,
    required this.endDate,
    this.arrivalNote,
    required this.durationLabel,
    this.facilitator,
    this.priceLabel,
    this.isOnline = false,
    required this.summary,
    this.highlights = const [],
    this.registrationNote,
  });

  bool get isUpcoming => endDate.isAfter(DateTime.now());

  String get dateRangeLabel {
    const months = [
      'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
      'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec',
    ];
    final startMonth = months[startDate.month - 1];
    final endMonth = months[endDate.month - 1];
    if (startDate.month == endDate.month && startDate.year == endDate.year) {
      return '$startMonth ${startDate.day}–${endDate.day}, ${startDate.year}';
    }
    return '$startMonth ${startDate.day} – $endMonth ${endDate.day}, ${endDate.year}';
  }
}

enum ProgramCategory { retreat, therapy, online, members }

extension ProgramCategoryLabel on ProgramCategory {
  String get label {
    switch (this) {
      case ProgramCategory.retreat:
        return 'Retreat';
      case ProgramCategory.therapy:
        return 'Therapy';
      case ProgramCategory.online:
        return 'Online';
      case ProgramCategory.members:
        return 'Members';
    }
  }
}
