import '../models/program.dart';

/// Source of truth for programs shown in the app.
///
/// Today this returns static data mirrored from tapoban.com/en/programs
/// (captured 2026-08-17). It is deliberately written as a `Future`-returning
/// repository so that swapping in a real backend later is a one-file change:
/// replace the body of [fetchPrograms] with an HTTP call and nothing in the
/// UI layer needs to know the difference.
class ProgramRepository {
  const ProgramRepository();

  Future<List<Program>> fetchPrograms() async {
    // Simulates the latency of a real API so loading states behave the same
    // once a backend is wired in.
    await Future.delayed(const Duration(milliseconds: 150));
    return _programs;
  }

  Future<Program?> fetchById(String id) async {
    final all = await fetchPrograms();
    for (final p in all) {
      if (p.id == id) return p;
    }
    return null;
  }
}

const _mysticRoseSummary =
    'A powerful journey through laughter, tears and silence designed to '
    'heal emotional wounds — three phases of three days each: laughter, '
    'emotional release through tears, then silent meditation.';
const _mysticRoseHighlights = [
  'Days 1–3: Laughter',
  'Days 4–6: Emotional release through tears',
  'Days 7–9: Silent meditation',
];

const _innerDiscoverySummary =
    'A week-long residential program focused on practicing core meditation '
    'techniques and building a daily mindfulness practice.';

const _noMindSummary =
    'Designed to release accumulated emotions, dissolve mental clutter, and '
    'experience moments of deep silence.';

const _transformationSummary =
    'A journey toward stillness, awareness, and pure joy.';

const _neoVipassanaSummary =
    'A unique blend of active and passive meditation techniques, along with '
    'celebration and joy, in the tradition Osho gave to the world.';

final List<Program> _programs = [
  Program(
    id: 'mystic-rose-therapy-aug-2026',
    title: 'Mystic-Rose Therapy',
    category: ProgramCategory.therapy,
    startDate: DateTime(2026, 8, 21),
    endDate: DateTime(2026, 8, 29),
    arrivalNote: 'Arrival Aug 20',
    durationLabel: '10 days',
    facilitator: 'Swami Anand Arhat',
    summary: _mysticRoseSummary,
    highlights: _mysticRoseHighlights,
  ),
  Program(
    id: 'inner-discovery-retreat-aug-2026',
    title: 'Inner-Discovery Retreat',
    category: ProgramCategory.retreat,
    startDate: DateTime(2026, 8, 22),
    endDate: DateTime(2026, 8, 30),
    durationLabel: '8 days',
    summary: _innerDiscoverySummary,
  ),
  Program(
    id: 'shaktipat-satsang-aug-2026',
    title: 'Shaktipat, Meditation & Satsang',
    category: ProgramCategory.online,
    startDate: DateTime(2026, 8, 30),
    endDate: DateTime(2026, 8, 30),
    durationLabel: '3 hours · Online (Zoom)',
    facilitator: 'Swami Anand Arun',
    priceLabel: '\$40 (sliding scale)',
    isOnline: true,
    summary:
        'A live online gathering with group meditation, Q&A, and Shaktipat '
        '— an energy transmission in which Swami Anand Arun "becomes a '
        'medium of our Master to shower his loving spiritual energy." '
        'Co-hosted with Osho Nirvana Ashram, San Diego. Live Russian '
        'translation available.',
    highlights: [
      'Los Angeles 7:30 AM · New York 10:30 AM',
      'India 8:00 PM · Nepal 8:15 PM',
      'Submit questions in advance to oshosandiego@gmail.com by Aug 29, 4 PM',
    ],
    registrationNote:
        'Pay via PayPal or Square, then register for the Zoom link.',
  ),
  Program(
    id: 'no-mind-therapy-sep-2026',
    title: 'No-Mind Therapy',
    category: ProgramCategory.therapy,
    startDate: DateTime(2026, 9, 2),
    endDate: DateTime(2026, 9, 8),
    arrivalNote: 'Arrival Sep 1',
    durationLabel: '8 days',
    facilitator: 'Swami Krishna Mohan',
    summary: _noMindSummary,
  ),
  Program(
    id: 'transformation-retreat-sep-2026',
    title: 'Transformation Retreat',
    category: ProgramCategory.retreat,
    startDate: DateTime(2026, 9, 11),
    endDate: DateTime(2026, 9, 19),
    durationLabel: '8 days',
    summary: _transformationSummary,
  ),
  Program(
    id: 'neo-vipassana-sep-2026',
    title: 'Osho Neo-Vipassana Retreat',
    category: ProgramCategory.retreat,
    startDate: DateTime(2026, 9, 11),
    endDate: DateTime(2026, 9, 19),
    durationLabel: '8 days',
    summary: _neoVipassanaSummary,
  ),
  Program(
    id: 'mystic-rose-therapy-sep-2026',
    title: 'Mystic-Rose Therapy',
    category: ProgramCategory.therapy,
    startDate: DateTime(2026, 9, 21),
    endDate: DateTime(2026, 9, 29),
    arrivalNote: 'Arrival Sep 20',
    durationLabel: '10 days',
    facilitator: 'Swami Anand Arhat',
    summary: _mysticRoseSummary,
    highlights: _mysticRoseHighlights,
  ),
  Program(
    id: 'inner-discovery-retreat-sep-2026',
    title: 'Inner-Discovery Retreat',
    category: ProgramCategory.retreat,
    startDate: DateTime(2026, 9, 22),
    endDate: DateTime(2026, 9, 30),
    durationLabel: '8 days',
    summary: _innerDiscoverySummary,
  ),
  Program(
    id: 'no-mind-therapy-oct-2026',
    title: 'No-Mind Therapy',
    category: ProgramCategory.therapy,
    startDate: DateTime(2026, 10, 2),
    endDate: DateTime(2026, 10, 8),
    arrivalNote: 'Arrival Oct 1',
    durationLabel: '8 days',
    facilitator: 'Swami Krishna Mohan',
    summary: _noMindSummary,
  ),
  Program(
    id: 'rssi-camp-oct-2026',
    title: 'RSSI Camp',
    category: ProgramCategory.members,
    startDate: DateTime(2026, 10, 9),
    endDate: DateTime(2026, 10, 17),
    durationLabel: '8 days',
    summary:
        'Meeting of the Rajneesh Sadhana Sangh International — open to RSSI '
        'members only.',
  ),
  Program(
    id: 'inner-discovery-retreat-oct-2026',
    title: 'Inner-Discovery Retreat',
    category: ProgramCategory.retreat,
    startDate: DateTime(2026, 10, 23),
    endDate: DateTime(2026, 10, 31),
    durationLabel: '8 days',
    summary: _innerDiscoverySummary,
  ),
  Program(
    id: 'no-mind-therapy-nov-2026',
    title: 'No-Mind Therapy',
    category: ProgramCategory.therapy,
    startDate: DateTime(2026, 11, 13),
    endDate: DateTime(2026, 11, 19),
    arrivalNote: 'Arrival Nov 12',
    durationLabel: '8 days',
    facilitator: 'Swami Krishna Mohan',
    summary: _noMindSummary,
  ),
  Program(
    id: 'mystic-rose-therapy-nov-2026',
    title: 'Mystic-Rose Therapy (Extended)',
    category: ProgramCategory.therapy,
    startDate: DateTime(2026, 11, 14),
    endDate: DateTime(2026, 12, 4),
    arrivalNote: 'Arrival Nov 13',
    durationLabel: '22 days',
    facilitator: 'Swami Anand Arhat',
    summary:
        'The extended edition of Mystic-Rose Therapy — seven-day phases of '
        'laughter, tears, and silence for a deeper process.',
    highlights: const [
      'Days 1–7: Laughter',
      'Days 8–14: Emotional release through tears',
      'Days 15–21: Silent meditation',
    ],
  ),
  Program(
    id: 'inner-discovery-retreat-nov-2026',
    title: 'Inner-Discovery Retreat',
    category: ProgramCategory.retreat,
    startDate: DateTime(2026, 11, 23),
    endDate: DateTime(2026, 11, 29),
    arrivalNote: 'Arrival Nov 22',
    durationLabel: '8 days',
    summary: _innerDiscoverySummary,
  ),
  Program(
    id: 'neo-vipassana-nov-2026',
    title: 'Osho Neo-Vipassana Retreat',
    category: ProgramCategory.retreat,
    startDate: DateTime(2026, 11, 23),
    endDate: DateTime(2026, 11, 29),
    arrivalNote: 'Arrival Nov 22',
    durationLabel: '8 days',
    summary: _neoVipassanaSummary,
  ),
  Program(
    id: 'no-mind-therapy-dec-2026',
    title: 'No-Mind Therapy',
    category: ProgramCategory.therapy,
    startDate: DateTime(2026, 12, 2),
    endDate: DateTime(2026, 12, 8),
    arrivalNote: 'Arrival Dec 1',
    durationLabel: '8 days',
    facilitator: 'Swami Krishna Mohan',
    summary: _noMindSummary,
  ),
  Program(
    id: 'transformation-retreat-dec-2026',
    title: 'Transformation Retreat',
    category: ProgramCategory.retreat,
    startDate: DateTime(2026, 12, 12),
    endDate: DateTime(2026, 12, 18),
    arrivalNote: 'Arrival Dec 11',
    durationLabel: '8 days',
    summary: _transformationSummary,
  ),
  Program(
    id: 'inner-discovery-retreat-dec-2026',
    title: 'Inner-Discovery Retreat',
    category: ProgramCategory.retreat,
    startDate: DateTime(2026, 12, 23),
    endDate: DateTime(2026, 12, 29),
    arrivalNote: 'Arrival Dec 22',
    durationLabel: '8 days',
    summary: _innerDiscoverySummary,
  ),
  Program(
    id: 'neo-vipassana-dec-2026',
    title: 'Osho Neo-Vipassana Retreat',
    category: ProgramCategory.retreat,
    startDate: DateTime(2026, 12, 23),
    endDate: DateTime(2026, 12, 29),
    arrivalNote: 'Arrival Dec 22',
    durationLabel: '8 days',
    summary: _neoVipassanaSummary,
  ),
];
