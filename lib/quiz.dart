import 'package:flutter/material.dart';
import 'package:quiz/question_screen.dart';
import 'package:quiz/questions.dart';
import 'package:quiz/result_screen.dart';
import 'package:quiz/start_screen.dart';

class Quiz extends StatefulWidget {
  Quiz({super.key});

  @override
  _QuizState createState() => _QuizState();
}

class _QuizState extends State<Quiz> {
  List<String> selectedAnswers = [];

  var activeScreen = 'start-screen';

  void switchScreen() {
    setState(() {
      activeScreen = 'question-screen';
    });
  }

  void moveToFirst() {
    setState(() {
    selectedAnswers.clear();
    activeScreen = 'start-screen';
    });
  }

  void chooseAnswer(String answer) {
    selectedAnswers.add(answer);

    if (selectedAnswers.length == questions.length) {
      setState(() {
        activeScreen = 'result-screen';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    
    Widget screen;

    if (activeScreen == 'start-screen') {
      screen = StartScreen(switchScreen);
    } else if (activeScreen == 'question-screen') {
      screen = QuestionScreen(onSelectAnswer: chooseAnswer);
    } else {
      screen = ResultsScreen(
        choosenAnswer: selectedAnswers,
        switchScreen: moveToFirst,
      );
    }

    return MaterialApp(
      home: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              const Color.fromARGB(255, 79, 13, 151),
              const Color.fromARGB(255, 107, 15, 168),
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: screen,
      ),
    );
  }
}
