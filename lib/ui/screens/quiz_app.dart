import 'package:flutter/material.dart';

import '../../service/quiz_service.dart';
import '../theme/theme.dart';
import 'welcome/welcome_screen.dart';
import 'questions/question_screen.dart';
import 'result/result_screen.dart';

enum SCREEN {WELCOME,QUESTION,RESULT}

class QuizApp extends StatefulWidget {
  final QuizService quizService;

  const QuizApp({super.key, required this.quizService});

  @override
  State<QuizApp> createState() => _QuizAppState();
}

class _QuizAppState extends State<QuizApp> {
  SCREEN _currentScreen = SCREEN.WELCOME;
  int _currentQuestionIndex = 0;

  void onStartPressed() {
    setState(() {
      _currentScreen = SCREEN.QUESTION;
      _currentQuestionIndex = 0; 
    });
  }

  void onAnswerSelected(String answer) {
    widget.quizService.setPlayerAnswer(widget.quizService.quiz.questions[_currentQuestionIndex].id, answer);
    
    setState(() {
      if (_currentQuestionIndex < widget.quizService.quiz.questions.length - 1) {
        _currentQuestionIndex++;
      } else {
        _currentScreen = SCREEN.RESULT;
      }
    });
  }

  void onReStartPressed() {
    setState(() {
      _currentScreen = SCREEN.WELCOME;
      _currentQuestionIndex = 0; 
    });
    widget.quizService.reset();
  }

  @override
  Widget build(BuildContext context) {
    Widget activeScreen;

    switch(_currentScreen){
      case SCREEN.WELCOME:
        activeScreen = WelcomeScreen(
          title: widget.quizService.quiz.title,
          onStartPresssed: onStartPressed, 
        );
      case SCREEN.QUESTION: 
        activeScreen = QuestionScreen(
          onAnswerSelected: onAnswerSelected,
          question: widget.quizService.quiz.questions[_currentQuestionIndex]
        );
      case SCREEN.RESULT:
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