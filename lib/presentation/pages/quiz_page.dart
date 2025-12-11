// lib/presentation/pages/quiz_page.dart
import 'dart:async';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_flutter/lucide_flutter.dart';
import 'package:hakkilo/core/themes/app_colors.dart';
import 'package:hakkilo/core/themes/app_text_styles.dart';
import 'package:hakkilo/presentation/widgets/custom_bottom_navigation.dart';

class QuizPage extends StatefulWidget {
  const QuizPage({super.key});

  @override
  State<QuizPage> createState() => _QuizPageState();
}

class _QuizPageState extends State<QuizPage> {
  // Quiz questions migrated from React
  final List<Map<String, dynamic>> _quizQuestions = [
    {
      'question': 'Comment dit-on "Arbre" en Fulfuldé ?',
      'image': 'tree,nature',
      'options': ['Lekki', 'Ndiyam', 'Naange', 'Gerte'],
      'correct': 0,
      'explanation': 'Lekki signifie Arbre en Fulfuldé.',
    },
    {
      'question': 'Que signifie "Nage" ?',
      'image': 'cow,farm',
      'options': ['Chien', 'Oiseau', 'Vache', 'Chat'],
      'correct': 2,
      'explanation': 'Nage signifie Vache en Fulfuldé.',
    },
    {
      'question': 'Comment dit-on "Bonjour" en Fulfuldé ?',
      'image': 'greeting,people',
      'options': ['On waawi', 'Jaaraama', 'A jaraama', 'Kosam'],
      'correct': 1,
      'explanation': 'Jaaraama est la manière de dire Bonjour.',
    },
    {
      'question': 'Que signifie "Mburu" ?',
      'image': 'bread,food',
      'options': ['Viande', 'Eau', 'Lait', 'Pain'],
      'correct': 3,
      'explanation': 'Mburu signifie Pain en Fulfuldé.',
    },
    {
      'question': 'Comment dit-on "Maison" en Fulfuldé ?',
      'image': 'house,home',
      'options': ['Gure', 'Suudu', 'Loowgal', 'Kilgal'],
      'correct': 1,
      'explanation': 'Suudu signifie Maison en Fulfuldé.',
    },
  ];

  int _currentQuestion = 0;
  int? _selectedAnswer;
  bool _showFeedback = false;
  int _score = 0;
  int _timeLeft = 15;
  bool _isQuizComplete = false;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _startTimer();
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  void _startTimer() {
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_timeLeft > 0 && !_showFeedback && !_isQuizComplete) {
        setState(() => _timeLeft--);
      } else if (_timeLeft == 0 && !_showFeedback) {
        _handleAnswer(-1); // Time's up
        timer.cancel();
      }
    });
  }

  void _handleAnswer(int index) {
    if (_showFeedback || _isQuizComplete) return;

    _timer?.cancel();
    setState(() {
      _selectedAnswer = index;
      _showFeedback = true;
    });

    if (index == _quizQuestions[_currentQuestion]['correct']) {
      setState(() => _score++);
    }

    Future.delayed(const Duration(seconds: 2), () {
      if (mounted) {
        _nextQuestion();
      }
    });
  }

  void _nextQuestion() {
    if (_currentQuestion < _quizQuestions.length - 1) {
      setState(() {
        _currentQuestion++;
        _selectedAnswer = null;
        _showFeedback = false;
        _timeLeft = 15;
      });
      _startTimer();
    } else {
      setState(() => _isQuizComplete = true);
    }
  }

  void _restartQuiz() {
    setState(() {
      _currentQuestion = 0;
      _selectedAnswer = null;
      _showFeedback = false;
      _score = 0;
      _timeLeft = 15;
      _isQuizComplete = false;
    });
    _timer?.cancel();
    _startTimer();
  }

  @override
  Widget build(BuildContext context) {
    if (_isQuizComplete) {
      return _buildResultsScreen();
    }

    final question = _quizQuestions[_currentQuestion];
    final isCorrect = _selectedAnswer == question['correct'];

    return Scaffold(
      backgroundColor: AppColors.primary,
      body: SafeArea(
        child: Column(
          children: [
            // Header with Timer
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.1),
              ),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      IconButton(
                        icon: const Icon(LucideIcons.chevronLeft, color: Colors.white),
                        onPressed: () => context.go('/'),
                      ),
                      Row(
                        children: [
                          const Icon(LucideIcons.clock, color: Colors.white, size: 20),
                          const SizedBox(width: 8),
                          Text(
                            '${_timeLeft}s',
                            style: AppTextStyles.heading6.copyWith(
                              color: _timeLeft <= 5 ? AppColors.accent : Colors.white,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(width: 48), // For balance
                    ],
                  ),
                  const SizedBox(height: 12),
                  // Progress dots
                  Row(
                    children: List.generate(
                      _quizQuestions.length,
                      (index) => Expanded(
                        child: Container(
                          height: 6,
                          margin: const EdgeInsets.symmetric(horizontal: 2),
                          decoration: BoxDecoration(
                            color: index < _currentQuestion
                                ? AppColors.success
                                : index == _currentQuestion
                                    ? Colors.white
                                    : Colors.white.withOpacity(0.3),
                            borderRadius: BorderRadius.circular(3),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // Question Content
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    // Question Card
                    Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(24),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.1),
                            blurRadius: 20,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      padding: const EdgeInsets.all(20),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Question ${_currentQuestion + 1}/${_quizQuestions.length}',
                            style: AppTextStyles.caption.copyWith(
                              color: AppColors.textTertiary,
                            ),
                          ),
                          const SizedBox(height: 12),
                          Text(
                            question['question'],
                            style: AppTextStyles.heading5.copyWith(
                              color: AppColors.textPrimary,
                            ),
                          ),
                          const SizedBox(height: 16),
                          Container(
                            height: 180,
                            width: double.infinity,
                            decoration: BoxDecoration(
                              color: AppColors.gray100,
                              borderRadius: BorderRadius.circular(16),
                            ),
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(16),
                              child: Image.network(
                                'https://source.unsplash.com/400x250/?${question['image']}',
                                fit: BoxFit.cover,
                                loadingBuilder: (context, child, loadingProgress) {
                                  if (loadingProgress == null) return child;
                                  return Center(
                                    child: CircularProgressIndicator(
                                      value: loadingProgress.expectedTotalBytes != null
                                          ? loadingProgress.cumulativeBytesLoaded /
                                              loadingProgress.expectedTotalBytes!
                                          : null,
                                    ),
                                  );
                                },
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 24),

                    // Answer Options
                    Column(
                      children: List.generate(
                        question['options'].length,
                        (index) {
                          final option = question['options'][index];
                          final isSelected = _selectedAnswer == index;
                          final isCorrectAnswer = index == question['correct'];

                          Color backgroundColor = Colors.white;
                          Color textColor = AppColors.textPrimary;
                          Color borderColor = Colors.transparent;

                          if (_showFeedback) {
                            if (isCorrectAnswer) {
                              backgroundColor = AppColors.success;
                              textColor = Colors.white;
                            } else if (isSelected && !isCorrect) {
                              backgroundColor = AppColors.error;
                              textColor = Colors.white;
                            } else {
                              backgroundColor = Colors.white;
                              textColor = AppColors.textTertiary;
                            }
                          } else if (isSelected) {
                            backgroundColor = AppColors.primary;
                            textColor = Colors.white;
                            borderColor = AppColors.primaryDark;
                          }

                          return Container(
                            margin: const EdgeInsets.only(bottom: 12),
                            child: ElevatedButton(
                              onPressed: _showFeedback
                                  ? null
                                  : () => _handleAnswer(index),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: backgroundColor,
                                foregroundColor: textColor,
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 20,
                                  vertical: 16,
                                ),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(16),
                                  side: BorderSide(
                                    color: borderColor,
                                    width: 2,
                                  ),
                                ),
                                elevation: 2,
                                shadowColor: Colors.black.withOpacity(0.1),
                              ),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Expanded(
                                    child: Text(
                                      option,
                                      style: TextStyle(
                                        color: textColor,
                                        fontSize: 16,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                  ),
                                  if (_showFeedback && isCorrectAnswer)
                                    const Icon(
                                      LucideIcons.check,
                                      color: Colors.white,
                                    ),
                                  if (_showFeedback && isSelected && !isCorrect)
                                    const Icon(
                                      LucideIcons.x,
                                      color: Colors.white,
                                    ),
                                ],
                              ),
                            ),
                          );
                        },
                      ),
                    ),

                    // Feedback
                    if (_showFeedback) ...[
                      const SizedBox(height: 24),
                      Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: isCorrect ? AppColors.success : AppColors.error,
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Row(
                          children: [
                            Icon(
                              isCorrect ? LucideIcons.check : LucideIcons.x,
                              color: Colors.white,
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Text(
                                isCorrect ? 'Bonne réponse !' : 'Mauvaise réponse',
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 16,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: const CustomBottomNavigation(),
    );
  }

  Widget _buildResultsScreen() {
    final percentage = (_score / _quizQuestions.length * 100).round();
    String emoji;

    if (percentage >= 80) {
      emoji = '🎉';
    } else if (percentage >= 60) {
      emoji = '👍';
    } else if (percentage >= 40) {
      emoji = '😊';
    } else {
      emoji = '📚';
    }

    return Scaffold(
      backgroundColor: AppColors.primary,
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(32),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.2),
                    blurRadius: 30,
                    offset: const Offset(0, 10),
                  ),
                ],
              ),
              padding: const EdgeInsets.all(32),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: 96,
                    height: 96,
                    decoration: BoxDecoration(
                      color: AppColors.accent,
                      shape: BoxShape.circle,
                    ),
                    child: Center(
                      child: Text(
                        emoji,
                        style: const TextStyle(fontSize: 48),
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),
                  Text(
                    'Quiz terminé !',
                    style: AppTextStyles.heading4.copyWith(
                      color: AppColors.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    '$percentage%',
                    style: const TextStyle(
                      fontSize: 64,
                      fontWeight: FontWeight.w700,
                      color: AppColors.primary,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'Vous avez répondu correctement à $_score sur ${_quizQuestions.length} questions',
                    style: AppTextStyles.body.copyWith(
                      color: AppColors.textSecondary,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 32),
                  ElevatedButton(
                    onPressed: () => context.go('/'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primary,
                      minimumSize: const Size(double.infinity, 56),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                    ),
                    child: Text(
                      'Retour à l\'accueil',
                      style: AppTextStyles.buttonLarge.copyWith(color: Colors.white),
                    ),
                  ),
                  const SizedBox(height: 16),
                  OutlinedButton(
                    onPressed: _restartQuiz,
                    style: OutlinedButton.styleFrom(
                      minimumSize: const Size(double.infinity, 56),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                      side: const BorderSide(color: AppColors.gray300),
                    ),
                    child: Text(
                      'Recommencer',
                      style: AppTextStyles.buttonLarge.copyWith(
                        color: AppColors.textPrimary,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
      bottomNavigationBar: const CustomBottomNavigation(),
    );
  }
}
