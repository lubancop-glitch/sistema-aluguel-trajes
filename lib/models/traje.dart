class Traje {
  final int id;
  String nome;
  String categoriaEvento;
  String status;
  String? observacao;
  double _valorAluguel = 0;

  Traje({
    required this.id,
    required this.nome,
    required this.categoriaEvento,
    this.status = 'Disponível',
    this.observacao,
    required double valorAluguel,
  }) {
    _valorAluguel = valorAluguel;
  }

  double get valorAluguel => _valorAluguel;

  double calcularAluguelFinal() {
    return _valorAluguel;
  }
}