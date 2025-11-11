import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:quizz_app/pages/home_page.dart';
import 'package:quizz_app/pages/quiz_page.dart';

class AppWidget extends StatelessWidget {
  const AppWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData.light(),
      title: 'Quiz Engenharia de Software',
      initialRoute: '/',
      routes: {

        '/': (_) => const HomePage(),
        '/quiz': (_) => const QuizPage(),
      },
    );
  }
}