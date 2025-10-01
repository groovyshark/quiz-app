import 'package:flutter/material.dart';

import 'package:quiz_app/data/questions.dart';

import 'package:quiz_app/screens/main_screen.dart';
import 'package:quiz_app/screens/questions_screen.dart';
import 'package:quiz_app/screens/results_screen.dart';


enum QuizScreenType {
  main,
  questions,
  results,
}

class Quiz extends StatefulWidget {
  const Quiz({super.key});

  @override
  State<Quiz> createState() {
    return _QuizState();
  }
}

class _QuizState extends State<Quiz> {
  QuizScreenType activeScreenType = QuizScreenType.main;

  List<String> selectedAnswers = [];

  void goToMain() {
    selectedAnswers.clear();

    switchToScreen(QuizScreenType.main);
  }

  void goToQuestions() {
    selectedAnswers.clear();
    
    switchToScreen(QuizScreenType.questions);
  }

  void goToResutls() {
    switchToScreen(QuizScreenType.results);
  }

  void switchToScreen(QuizScreenType screenType) {
    setState(() {
      activeScreenType = screenType;
    });
  }

  Widget getActiveScreen() {
    switch (activeScreenType) {
      case QuizScreenType.main:
        return MainScreen(goToQuestions);
      case QuizScreenType.questions:
        return QuestionsScreen(chooseAnswer);
      case QuizScreenType.results:
        return ResultsScreen(selectedAnswers, goToMain);
    }
  }

    void chooseAnswer(String answer) {
    selectedAnswers.add(answer);

    if (selectedAnswers.length == questions.length) {
      goToResutls();
    }
  }

  @override
  Widget build(context) {
    return MaterialApp(
      home: Scaffold(
        backgroundColor: Colors.deepPurple,
        body: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Colors.deepPurple, Colors.deepPurpleAccent,],
              begin: AlignmentGeometry.topCenter,
              end: AlignmentGeometry.bottomCenter,
            ),
          ),
          child: getActiveScreen(),
        ),
      ),
    );
  }
}