import 'package:go_router/go_router.dart';
import '../presentation/screens/main_shell.dart';
import '../presentation/screens/home/home_screen.dart';
import '../presentation/screens/word_list/word_list_screen.dart';
import '../presentation/screens/study/study_screen.dart';
import '../presentation/screens/study/study_result_screen.dart';
import '../presentation/screens/stats/stats_screen.dart';

final appRouter = GoRouter(
  initialLocation: '/',
  routes: [
    StatefulShellRoute.indexedStack(
      builder: (context, state, shell) => MainShell(shell: shell),
      branches: [
        StatefulShellBranch(routes: [
          GoRoute(path: '/', builder: (_, __) => const HomeScreen()),
        ]),
        StatefulShellBranch(routes: [
          GoRoute(path: '/words', builder: (_, __) => const WordListScreen()),
        ]),
        StatefulShellBranch(routes: [
          GoRoute(
            path: '/study',
            builder: (_, __) => const StudyScreen(),
            routes: [
              GoRoute(
                path: 'result',
                builder: (_, state) {
                  final extra = state.extra as Map<String, int>;
                  return StudyResultScreen(
                    knownCount: extra['known']!,
                    unknownCount: extra['unknown']!,
                  );
                },
              ),
            ],
          ),
        ]),
        StatefulShellBranch(routes: [
          GoRoute(path: '/stats', builder: (_, __) => const StatsScreen()),
        ]),
      ],
    ),
  ],
);
