import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'package:quiz_app/components/default_button.dart';

class MainScreen extends StatelessWidget {
  const MainScreen(this.startQuizCallback, {super.key});

  final VoidCallback startQuizCallback;
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: Colors.deepPurple,
        body: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [Colors.deepPurple, Colors.deepPurpleAccent,],
              begin: AlignmentGeometry.topLeft,
              end: AlignmentGeometry.bottomRight,
            ),
          ),
          child: Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Image.asset(
                  'assets/images/quiz-logo.png',
                  scale: 2,
                  color: Color.fromRGBO(255, 255, 255, 0.6),
                ),
                SizedBox(height: 30),
                Text(
                  'Learn Flutter the fun way',
                  style: GoogleFonts.jetBrainsMono(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 30),
                DefaultButton(
                  text: 'Start Quiz',
                  onTap: startQuizCallback,
                  iconData: Icons.play_arrow,
                ),
              ],
            ),
          ),
        ),
      );
  }
}