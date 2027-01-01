import 'package:material_ui/material_ui.dart';

import '../../../core/constants/app_dimensions.dart';
import '../../flashcards/screens/flashcards_screen.dart';
import '../../quizzes/screens/quizzes_screen.dart';
import '../../subjects/screens/subjects_screen.dart';
import '../data/home_sample_data.dart';
import '../widgets/deck_tile.dart';
import '../widgets/due_today_card.dart';
import '../widgets/home_bottom_nav.dart';
import '../widgets/home_header.dart';
import '../widgets/quick_actions.dart';
import '../widgets/streak_card.dart';
import 'coming_soon_screen.dart';

/// The app's main entry point.
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  void _open(BuildContext context, String title) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => switch (title) {
          'Flashcards' => const FlashcardsScreen(),
          'Quizzes' => const QuizzesScreen(),
          'Subjects' => const SubjectsScreen(),
          _ => ComingSoonScreen(title: title),
        },
      ),
    );
  }

  /// Lets the user choose between the two ways of studying.
  Future<void> _openStudy(BuildContext context) async {
    final choice = await showModalBottomSheet<String>(
      context: context,
      builder: (sheetContext) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            for (final name in ['Flashcards', 'Quizzes'])
              ListTile(
                title: Text(name),
                onTap: () => Navigator.of(sheetContext).pop(name),
              ),
          ],
        ),
      ),
    );
    if (choice != null && context.mounted) _open(context, choice);
  }

  void _onTab(BuildContext context, HomeTab tab) {
    switch (tab) {
      case HomeTab.home:
        break;
      case HomeTab.library:
        _open(context, 'Subjects');
      case HomeTab.scan:
        _open(context, 'Scan notes');
      case HomeTab.study:
        _openStudy(context);
      case HomeTab.profile:
        _open(context, 'Profile');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Lets the content sit behind the raised part of the Scan button.
      extendBody: true,
      bottomNavigationBar: HomeBottomNav(
        onSelected: (tab) => _onTab(context, tab),
      ),
      body: Builder(
        builder: (context) => SingleChildScrollView(
          padding: EdgeInsets.fromLTRB(
            AppSpacing.xl,
            MediaQuery.paddingOf(context).top + 14,
            AppSpacing.xl,
            // The navigation bar's height, plus the gap above it.
            MediaQuery.paddingOf(context).bottom + 3,
          ),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(
                maxWidth: AppSizes.maxContentWidth,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  HomeHeader(
                    userName: HomeSampleData.userName,
                    subtitle: HomeSampleData.nextExam,
                    onNotifications: () => _open(context, 'Notifications'),
                  ),
                  const SizedBox(height: 18),
                  DueTodayCard(
                    cardsDue: HomeSampleData.cardsDue,
                    minutes: HomeSampleData.reviewMinutes,
                    progress: HomeSampleData.reviewProgress,
                    source: HomeSampleData.dueDecks,
                    onStartReview: () => _open(context, 'Flashcards'),
                  ),
                  const SizedBox(height: AppSpacing.lg),
                  QuickActions(
                    onScan: () => _open(context, 'Scan notes'),
                    onImport: () => _open(context, 'Import'),
                  ),
                  const SizedBox(height: 18),
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          'Continue studying',
                          style: Theme.of(context).textTheme.titleMedium
                              ?.copyWith(height: 26 / 18),
                        ),
                      ),
                      TextButton(
                        onPressed: () => _open(context, 'Subjects'),
                        style: TextButton.styleFrom(
                          padding: EdgeInsets.zero,
                          minimumSize: const Size(48, 42),
                          tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                          alignment: Alignment.centerRight,
                          textStyle: Theme.of(context).textTheme.titleSmall
                              ?.copyWith(fontWeight: FontWeight.w700),
                        ),
                        child: const Text('See all'),
                      ),
                    ],
                  ),
                  const SizedBox(height: 7),
                  for (final deck in HomeSampleData.decks)
                    Padding(
                      padding: const EdgeInsets.only(bottom: AppSpacing.sm),
                      child: DeckTile(
                        deck: deck,
                        onTap: () => _open(context, deck.title),
                      ),
                    ),
                  const SizedBox(height: AppSpacing.xs),
                  const StreakCard(days: HomeSampleData.streakDays),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
