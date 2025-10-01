import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'package:quiz_app/components/answer_button.dart';

import 'package:quiz_app/data/questions.dart';
import 'package:quiz_app/models/quiz_question.dart';

class QuestionsScreen extends StatefulWidget {
  const QuestionsScreen(this.chooseAnswerCallback, {super.key});

  final void Function(String) chooseAnswerCallback;

  @override
  State<QuestionsScreen> createState() {
    return _QuestionsScreenState();
  }
}

class _QuestionsScreenState extends State<QuestionsScreen> {
  late QuizQuestion question;
  late List<String> _shuffledAnswers;
  
  int nextIndex = 0;

  void _prepareNextQuestion() {
    question = questions[nextIndex];
    _shuffledAnswers = question.getShuffledAnswers();
  }

  void _answerQuestion(String answer) {
    widget.chooseAnswerCallback(answer);

    setState(() {
      if (++nextIndex < questions.length) {
        _prepareNextQuestion();
      }
    });
  }

  @override
  void initState() {
    super.initState();

   _prepareNextQuestion();
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Text(
              question.text,
              style: GoogleFonts.jetBrainsMono(
                color: Colors.white,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.center,
            ),
          ),
          SizedBox(height: 30.0,),
          ListView.separated(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            padding: const EdgeInsets.symmetric(horizontal: 24),
            itemCount: _shuffledAnswers.length,
            itemBuilder: (BuildContext context, int index) {
              String answer = _shuffledAnswers[index];
              return AnswerButton(
                answerText: answer,
                onTap: () {
                  _answerQuestion(answer);
                });
            },
            separatorBuilder: (_, _) => const SizedBox(height: 10.0,),
            ),
        ],
      ),
    );
  }
}