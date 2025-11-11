import 'package:flutter/material.dart';
import 'package:quizz_app/core/questions_data.dart';
import 'package:quizz_app/core/colors.dart';
import 'package:quizz_app/core/utils.dart';
import 'package:quizz_app/widgets/quiz_option.dart';
import 'package:quizz_app/widgets/quiz_result_dialog.dart';
import 'package:quizz_app/widgets/custom_button.dart';

class QuizPage extends StatefulWidget {
  const QuizPage({super.key});

  @override
  State<QuizPage> createState() => _QuizPageState();
}

class _QuizPageState extends State<QuizPage> {
  int perguntaAtual = 0;
  int? respostaSelecionada;
  bool respondeu = false;
  int pontuacao = 0;

 void confirmar() {
  if (perguntaAtual < 0 || perguntaAtual >= questoes.length) return;

  final q = questoes[perguntaAtual];
  final correta = q['reposta'];
  final peso = q['peso'];

  if (correta is! int || peso is! int) {
    print('⚠️ Questão mal configurada!');
    return;
  }

  if (respostaSelecionada == correta) {
    pontuacao += peso;
  }

  setState(() {
    respondeu = true;
  });
}

  void proxima() {
    if (perguntaAtual < questoes.length - 1) {
      setState(() {
        perguntaAtual++;
        respostaSelecionada = null;
        respondeu = false;
      });
    } else {
      final total = calcularPontuacaoTotal(questoes);
      showDialog(
        context: context,
        builder: (_) => QuizResultDialog(
          pontuacao: pontuacao,
          total: total,
          onReiniciar: () {
            Navigator.pop(context);
            setState(() {
              perguntaAtual = 0;
              pontuacao = 0;
              respostaSelecionada = null;
              respondeu = false;
            });
          },
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final questao = questoes[perguntaAtual];
    
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Pergunta ${perguntaAtual + 1}/${questoes.length}',
        ),
        backgroundColor: corPrincipal,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              questao['pergunta'],
              style: const TextStyle(fontSize: 18),
            ),
            const SizedBox(height: 16),
            ...List.generate(questao['alternativas'].length, (i) {
              return QuizOption(
                texto:
                    '${String.fromCharCode(65 + i)}) ${questao['alternativas'][i]}',
                selecionado: respostaSelecionada == i,
                desativado: respondeu,
                correto: i == questao['reposta'],
                onTap: () => setState(() => respostaSelecionada = i),
              );
            }),
            const Spacer(),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                CustomButton(
                  texto: 'Confirmar',
                  onPressed: respondeu || respostaSelecionada == null
                      ? null
                      : confirmar,
                ),
                CustomButton(
                  texto: perguntaAtual == questoes.length - 1
                      ? 'Finalizar'
                      : 'Próxima',
                  onPressed: respondeu ? proxima : null,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
