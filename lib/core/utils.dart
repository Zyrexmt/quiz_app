int calcularPontuacaoTotal(List<Map<String, dynamic>> questoes) {
  return questoes.fold(0, (soma, q) => soma + (q['peso'] as int));
}
