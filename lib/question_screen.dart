import 'package:flutter/material.dart';
import 'package:quiz/components/style_button.dart';
import 'package:quiz/questions.dart';
import 'package:google_fonts/google_fonts.dart';

class QuestionScreen extends StatefulWidget {

  QuestionScreen({super.key, required this.onSelectAnswer});

  final void Function(String answer) onSelectAnswer;


  @override
  _QuestionScreenState createState() => _QuestionScreenState();
}

class _QuestionScreenState extends State<QuestionScreen> {

  var currentQuestionIdx = 0 ;


  void answerQuestion (String selectedAnswer) {
    widget.onSelectAnswer(selectedAnswer);
    setState(() {
      if (currentQuestionIdx < questions.length - 1) {
          currentQuestionIdx++;
      }
    });
  }

  @override
  Widget build(BuildContext context) {

    final currentQuestion = questions[currentQuestionIdx];

    return SizedBox(
      width: double.infinity,
      child: Center(
        child: Container(
          margin: EdgeInsets.all(40),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                currentQuestion.text,
                textAlign: TextAlign.center,
                style: GoogleFonts.lato(
                  color : const Color.fromARGB(255, 176, 105, 247),
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  decoration: TextDecoration.none
                )
              ),
          
              const SizedBox(
                height: 31,
              ),
          
              ...currentQuestion.getShuffledAnswers().map((item) {
               return StyleButton(answer: item, onTap:  () {
                answerQuestion(item);
               });
              })
          
            ],
          ),
        ),
      ),
    );
  }
}
