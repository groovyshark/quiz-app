import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:quiz_app/components/question_summary.dart';

import 'package:quiz_app/data/questions.dart';
import 'package:quiz_app/components/default_button.dart';

class ResultsScreen extends StatelessWidget {
  const ResultsScreen(this.selectedAnswers, this.returnToMainCallback, {super.key});

  final List<String> selectedAnswers;
  final VoidCallback returnToMainCallback;

  List<Map<String, Object>> getSummaryData() {
    final List<Map<String, Object>> summary = [];

    for (int i = 0; i < selectedAnswers.length; i++) {
      summary.add({
        "question_index": i,
        "question_text": questions[i].text,
        "correct_answer": questions[i].answers[0],
        "selected_answer": selectedAnswers[i],
      });
    }

    return summary;
  }

  @override
  Widget build(BuildContext context) {
    final summaryData = getSummaryData();

    final int totalNumberQuestions = questions.length;
    final int correctNumberQuestions = summaryData.where((data) {
      return data['correct_answer'] == data['selected_answer'];
    }).length;

    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Text(
              'You answered $correctNumberQuestions out of $totalNumberQuestions questions correctly',
              style: GoogleFonts.jetBrainsMono(
                color: Colors.white,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.center,
            ),
          ),
          const SizedBox(height: 20.0,),
          Flexible(
            child: FractionallySizedBox(
              heightFactor: 0.85,
              child: QuestionSummary(summaryData)),
          ),
          const SizedBox(height: 10.0,),
          DefaultButton(text: 'Go To Main Screen', onTap: returnToMainCallback, iconData: Icons.refresh),
        ],
      ),
    );
  }
}