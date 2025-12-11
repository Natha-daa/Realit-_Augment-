// lib/core/routes/app_router.dart
import 'package:go_router/go_router.dart';
import 'package:hakkilo/presentation/pages/home_page.dart';
import 'package:hakkilo/presentation/pages/lessons_list_page.dart';
import 'package:hakkilo/presentation/pages/lesson_detail_page.dart';
import 'package:hakkilo/presentation/pages/camera_page.dart';
import 'package:hakkilo/presentation/pages/quiz_page.dart';
import 'package:hakkilo/presentation/pages/vocabulary_page.dart';
import 'package:hakkilo/presentation/pages/settings_page.dart';
import 'package:hakkilo/presentation/pages/quiz_results_page.dart';

class AppRouter {
  static GoRouter get router => _router;

  static final _router = GoRouter(
    initialLocation: '/',
    routes: [
      GoRoute(
        path: '/',
        name: 'home',
        builder: (context, state) => const HomePage(),
      ),
      GoRoute(
        path: '/lessons',
        name: 'lessons',
        builder: (context, state) => const LessonsListPage(),
      ),
      GoRoute(
        path: '/lesson/:category',
        name: 'lessonDetail',
        builder: (context, state) {
          final category = state.pathParameters['category'] ?? 'nature';
          return LessonDetailPage(category: category);
        },
      ),
      GoRoute(
        path: '/camera',
        name: 'camera',
        builder: (context, state) => const CameraPage(),
      ),
      GoRoute(
        path: '/quiz',
        name: 'quiz',
        builder: (context, state) => const QuizPage(),
      ),
      GoRoute(
        path: '/quiz/results',
        name: 'quizResults',
        builder: (context, state) {
          final score = state.extra as int? ?? 0;
          final total = state.queryParameters['total'] != null
              ? int.parse(state.queryParameters['total']!)
              : 5;
          return QuizResultsPage(score: score, totalQuestions: total);
        },
      ),
      GoRoute(
        path: '/vocabulary',
        name: 'vocabulary',
        builder: (context, state) => const VocabularyPage(),
      ),
      GoRoute(
        path: '/settings',
        name: 'settings',
        builder: (context, state) => const SettingsPage(),
      ),
    ],
    errorBuilder: (context, state) => Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.error_outline, size: 64, color: Colors.grey),
            const SizedBox(height: 16),
            Text(
              'Page non trouvée',
              style: Theme.of(context).textTheme.headline5,
            ),
            const SizedBox(height: 8),
            Text(
              'La page que vous recherchez n\'existe pas.',
              style: Theme.of(context).textTheme.bodyText2,
            ),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: () => context.go('/'),
              child: const Text('Retour à l\'accueil'),
            ),
          ],
        ),
      ),
    ),
    redirect: (context, state) {
      // Ici vous pouvez ajouter de la logique d'authentification
      return null;
    },
  );
}
