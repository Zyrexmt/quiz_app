import 'package:flutter/material.dart';
import 'package:quizz_app/core/colors.dart';


class QuizOption extends StatelessWidget {
  final String texto;
  final bool selecionado;
  final bool desativado;
  final bool correto;
  final VoidCallback? onTap;

  const QuizOption({
    super.key,
    required this.texto,
    required this.selecionado,
    required this.desativado,
    required this.correto,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    Color corFundo;

    if (desativado) {
      if (correto) {
        corFundo = Colors.green; // certa
      } else if (selecionado) {
        corFundo = Colors.red; // errada escolhida
      } else {
        corFundo = Colors.white; // neutra
      }
    } else {
      corFundo = selecionado ? Colors.blue.shade100 : Colors.white;
    }

    return Card(
      color: corFundo,
      child: ListTile(
        title: Text(texto),
        onTap: desativado ? null : onTap,
      ),
    );
  }
}