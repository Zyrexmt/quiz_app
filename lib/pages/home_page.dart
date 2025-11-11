import 'package:flutter/material.dart';
import 'package:quizz_app/core/colors.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: corSecundaria,
      body: Center(
        child: ElevatedButton(onPressed: () => Navigator.pushNamed(context, '/quiz'), style: ElevatedButton.styleFrom(
          backgroundColor: corPrincipal,
          foregroundColor: Colors.white
        ), child: const Text('Iniciar Quiz')),
      ),
    );
  }
}