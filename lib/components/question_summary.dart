import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class QuestionSummary extends StatelessWidget {
  const QuestionSummary(this.summaryData, {super.key});

  final List<Map<String, Object>> summaryData;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: ListView.separated(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
        itemCount: summaryData.length,
        separatorBuilder: (_, _) => const SizedBox(height: 12),
        itemBuilder: (context, index) {
          final data = summaryData[index];

          final correctAnswer = data['correct_answer'] as String;
          final selectedAnswer = data['selected_answer'] as String;
          final isCorrectAnswer = correctAnswer == selectedAnswer;

          return Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: isCorrectAnswer ? Colors.greenAccent : Colors.pinkAccent, // Set the background color of the circle
                  shape: BoxShape.circle, // Crucially, set the shape to BoxShape.circle
                  border: isCorrectAnswer ? Border.all( // Optional: Add a border to the circle
                    color: Colors.deepPurple,
                    width: 2,
                  ) : Border(),
                ),
                child: Center(
                  child: Text(
                    style: GoogleFonts.jetBrainsMono(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                    '${(data['question_index'] as int) + 1}'
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      style: GoogleFonts.jetBrainsMono(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                      textAlign: TextAlign.left,
                      data['question_text'] as String
                    ),
                    // Text(
                    //   style: GoogleFonts.jetBrainsMono(
                    //     fontSize: 14,
                    //     fontWeight: FontWeight.bold,
                    //     color: Colors.greenAccent,
                    //   ),
                    //   correctAnswer,
                    // ),
                    Text(
                      style: GoogleFonts.jetBrainsMono(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: isCorrectAnswer ? Colors.greenAccent : Colors.pinkAccent,
                      ),
                      selectedAnswer,
                    ),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}