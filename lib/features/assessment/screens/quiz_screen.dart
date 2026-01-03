import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/di/injection.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/custom_back_button.dart';
import '../../assessment/presentation/bloc/quiz_bloc.dart';
import '../../../../domain/entities/quiz.dart';

class QuizScreen extends StatefulWidget {
  const QuizScreen({super.key});

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  int _currentQuestionIndex = 0;
  int? _selectedOption;
  int _score = 0;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<QuizBloc>()..add(const QuizLoadEvent('quiz_1')), // Mock ID
      child: Scaffold(
        backgroundColor: AppColors.white,
        appBar: AppBar(
          leading: const CustomBackButton(),
          title: const Text('Weekly Quiz'),
          backgroundColor: AppColors.white,
          elevation: 0,
          actions: [
            Center(
              child: Padding(
                padding: const EdgeInsets.only(right: 16.0),
                child: Row(
                  children: [
                    const Icon(Icons.timer_outlined, size: 18, color: AppColors.maroon),
                    const SizedBox(width: 4),
                    const Text(
                      '14:25',
                      style: TextStyle(color: AppColors.maroon, fontWeight: FontWeight.bold),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
        body: BlocBuilder<QuizBloc, QuizState>(
          builder: (context, state) {
            if (state is QuizLoading) {
              return const Center(child: CircularProgressIndicator());
            } else if (state is QuizError) {
              return Center(child: Text(state.message));
            } else if (state is QuizLoaded) {
              final quiz = state.quiz;
              final currentQuestion = quiz.questions[_currentQuestionIndex];

              return Padding(
                padding: const EdgeInsets.all(24.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    LinearProgressIndicator(
                      value: (_currentQuestionIndex + 1) / quiz.questions.length,
                      backgroundColor: AppColors.lightGray,
                      valueColor: const AlwaysStoppedAnimation<Color>(AppColors.deepBlue),
                    ),
                    const SizedBox(height: 32),
                    Text(
                      'Question ${_currentQuestionIndex + 1}/${quiz.questions.length}',
                      style: const TextStyle(color: AppColors.textSecondary, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      currentQuestion.text,
                      style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, height: 1.4),
                    ),
                    const SizedBox(height: 32),
                    Expanded(
                      child: ListView.separated(
                        itemCount: currentQuestion.options.length,
                        separatorBuilder: (context, index) => const SizedBox(height: 16),
                        itemBuilder: (context, index) {
                          final isSelected = _selectedOption == index;
                          return GestureDetector(
                            onTap: () => setState(() => _selectedOption = index),
                            child: Container(
                              padding: const EdgeInsets.all(20),
                              decoration: BoxDecoration(
                                color: isSelected ? AppColors.deepBlue.withValues(alpha: 0.05) : AppColors.white,
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(
                                  color: isSelected ? AppColors.deepBlue : AppColors.lightGray,
                                  width: 2,
                                ),
                              ),
                              child: Row(
                                children: [
                                  Container(
                                    width: 24,
                                    height: 24,
                                    decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      border: Border.all(
                                        color: isSelected ? AppColors.deepBlue : Colors.grey,
                                        width: 2,
                                      ),
                                      color: isSelected ? AppColors.deepBlue : Colors.transparent,
                                    ),
                                    child: isSelected
                                        ? const Icon(Icons.check, size: 16, color: Colors.white)
                                        : null,
                                  ),
                                  const SizedBox(width: 16),
                                  Expanded(
                                    child: Text(
                                      currentQuestion.options[index],
                                      style: TextStyle(
                                        fontSize: 16,
                                        fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                                        color: isSelected ? AppColors.deepBlue : AppColors.textPrimary,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                    ElevatedButton(
                      onPressed: _selectedOption == null
                          ? null
                          : () => _handleNext(context, quiz),
                      style: ElevatedButton.styleFrom(
                        minimumSize: const Size(double.infinity, 56),
                      ),
                      child: Text(_currentQuestionIndex == quiz.questions.length - 1 ? 'Finish Quiz' : 'Next Question'),
                    ),
                  ],
                ),
              );
            }
            return const SizedBox.shrink();
          },
        ),
      ),
    );
  }

  void _handleNext(BuildContext context, Quiz quiz) {
    // Calculate score
    if (_selectedOption == quiz.questions[_currentQuestionIndex].correctOptionIndex) {
      _score++;
    }

    if (_currentQuestionIndex < quiz.questions.length - 1) {
      setState(() {
        _currentQuestionIndex++;
        _selectedOption = null;
      });
    } else {
       // Submit score
       context.read<QuizBloc>().add(QuizSubmitEvent(quiz.id, _score));
       _showResults(quiz.questions.length);
    }
  }

  void _showResults(int totalQuestions) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        title: const Text('Quiz Completed!'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.emoji_events, size: 64, color: AppColors.accentOrange),
            const SizedBox(height: 16),
            Text('You scored $_score/$totalQuestions!', style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            const Text('Congratulations! You have completed the quiz.'),
          ],
        ),
        actions: [
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context); // Pop dialog
              Navigator.pop(context); // Pop quiz screen
            },
            child: const Text('Back to Lessons'),
          ),
        ],
      ),
    );
  }
}
