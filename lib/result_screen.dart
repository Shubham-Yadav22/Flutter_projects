import 'package:flutter/material.dart';
import 'package:quiz/questions.dart';
import 'package:quiz/questions_summary.dart';

class ResultsScreen extends StatelessWidget {
  const ResultsScreen({super.key,required this.choosenAnswer , required this.switchScreen});

  final List<String> choosenAnswer;

  final void Function() switchScreen;

  List<Map<String, Object>> getSummaryData() {
    final List<Map<String, Object>> summary = [];

    for (var i = 0; i < choosenAnswer.length; i++) {
      summary.add({
        'question_index': i,
        'question': questions[i].text,
        'correct_answer': questions[i].options[0],
        'attempted_answer': choosenAnswer[i],
      });
    }
    return summary;
  }

  @override
  Widget build(BuildContext context) {
    final summaryData = getSummaryData();
    final numTotalQuestions = questions.length;
    final numCorrectQuestion = summaryData.where((data) {
      return data['correct_answer'] == data['attempted_answer'];
    }).length;

    return SizedBox(
      width: double.infinity,
      child: Container(
        margin: const EdgeInsets.all(40),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'You answered $numCorrectQuestion out of $numTotalQuestions questions correctly!',
              style: TextStyle(
                color: const Color.fromARGB(255, 20, 10, 27),
                fontSize: 25,
                decoration: TextDecoration.none
              ),
              textAlign: TextAlign.center,
            ),

            SizedBox(
              height: 30,
            ),

            QuestionsSummary(
              summaryData: summaryData,
            ),

            SizedBox(
              height: 30,
            ),

            TextButton(onPressed: switchScreen, child: Text('Restart Quiz')),
          ],
        ),
      ),
    );
  }
}
