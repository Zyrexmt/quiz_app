import 'package:flutter/material.dart';

class QuizResultDialog extends StatelessWidget {
  final int pontuacao;
  final int total;
  final VoidCallback onReiniciar;

  const QuizResultDialog({
    super.key,
    required this.pontuacao,
    required this.total,
    required this.onReiniciar
    });

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Resultado'),
      content: Text('Você fez $pontuacao de $total pontos!'),
      actions: [
        TextButton(onPressed: onReiniciar, child: const Text('Reiniciar'))
      ],
    );
  }
}
