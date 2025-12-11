// lib/main.dart
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:hakkilo/core/routes/app_router.dart';
import 'package:hakkilo/core/themes/app_theme.dart';
import 'package:hakkilo/data/repositories/lesson_repository_impl.dart';
import 'package:hakkilo/data/repositories/vocabulary_repository_impl.dart';
import 'package:hakkilo/presentation/blocs/lesson/lesson_bloc.dart';
import 'package:hakkilo/presentation/blocs/vocabulary/vocabulary_bloc.dart';
import 'package:hakkilo/presentation/blocs/quiz/quiz_bloc.dart';
import 'package:hakkilo/presentation/blocs/auth/auth_bloc.dart';
import 'package:hakkilo/data/services/firebase_service.dart';
import 'package:provider/provider.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialisation Firebase
  // TODO: Add your Firebase options here
  await Firebase.initializeApp();

  // Configuration hors ligne Firestore
  await FirebaseService.enablePersistence();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        // Repositories
        Provider<LessonRepositoryImpl>(
          create: (_) => LessonRepositoryImpl(),
        ),
        Provider<VocabularyRepositoryImpl>(
          create: (context) => VocabularyRepositoryImpl(
            lessonRepository: context.read<LessonRepositoryImpl>(),
          ),
        ),

        // BLoCs
        BlocProvider<AuthBloc>(
          create: (context) => AuthBloc(),
        ),
        BlocProvider<LessonBloc>(
          create: (context) => LessonBloc(
            repository: context.read<LessonRepositoryImpl>(),
          ),
        ),
        BlocProvider<VocabularyBloc>(
          create: (context) => VocabularyBloc(
            repository: context.read<VocabularyRepositoryImpl>(),
          ),
        ),
        BlocProvider<QuizBloc>(
          create: (context) => QuizBloc(),
        ),
      ],
      child: MaterialApp.router(
        title: 'Hakkilo-Learn',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.lightTheme,
        darkTheme: AppTheme.darkTheme,
        routerConfig: AppRouter.router,
        builder: (context, child) {
          return MediaQuery(
            data: MediaQuery.of(context).copyWith(
              textScaler: TextScaler.linear(1.0),
            ),
            child: child!,
          );
        },
      ),
    );
  }
}