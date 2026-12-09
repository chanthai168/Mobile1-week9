import 'package:flutter/material.dart';

import '../../service/quiz_service.dart';
import '../theme/theme.dart';
import 'welcome/welcome_screen.dart';
import 'questions/question_screen.dart';
import 'result/result_screen.dart';

class QuizApp extends StatefulWidget {
  final QuizService quizService;

  const QuizApp({super.key, required this.quizService});

  @override
  State<QuizApp> createState() => _QuizAppState();
}

class _QuizAppState extends State<QuizApp> {
  String _currentScreen = 'welcome';
  int _currentQuestionIndex = 0;

  void onStartPressed() {
    setState(() {
      _currentScreen = 'question';
      _currentQuestionIndex = 0; 
    });
  }

  void onAnswerSelected(String answer) {
    widget.quizService.setPlayerAnswer(widget.quizService.quiz.questions[_currentQuestionIndex].id, answer);
    
    setState(() {
      if (_currentQuestionIndex < widget.quizService.quiz.questions.length - 1) {
        _currentQuestionIndex++;
      } else {
        _currentScreen = 'result';
      }
    });
  }

  void onReStartPressed() {
    setState(() {
      _currentScreen = 'welcome';
      _currentQuestionIndex = 0; 
    });
    widget.quizService.reset();
  }

  @override
  Widget build(BuildContext context) {
    Widget activeScreen;

    if (_currentScreen == 'welcome') {
      activeScreen = WelcomeScreen(
        title: widget.quizService.quiz.title,
        onStartPresssed: onStartPressed, 
      );
    } else if (_currentScreen == 'question') {
      activeScreen = QuestionScreen(
        onAnswerSelected: onAnswerSelected,
        question: widget.quizService.quiz.questions[_currentQuestionIndex]
      );
    } else {
      activeScreen = ResultScreen(
        onReStartPressed: onReStartPressed,
        score: widget.quizService.score,
        total: widget.quizService.quiz.questions.length,
      );
    }

    return MaterialApp(
      home: Scaffold(
        backgroundColor: AppTheme.primaryColor,
        body: Center(
          child: activeScreen,
        ),
      ),
    );
  }
}