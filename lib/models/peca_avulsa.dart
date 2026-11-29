import 'traje.dart';

class PecaAvulsa extends Traje {
  String tipoPeca;

  PecaAvulsa({
    required int id,
    required String nome,
    required String categoriaEvento,
    String status = 'Disponível',
    String? observacao,
    required double valorAluguel,
    required this.tipoPeca,
  }) : super(
          id: id,
          nome: nome,
          categoriaEvento: categoriaEvento,
          status: status,
          observacao: observacao,
          valorAluguel: valorAluguel,
        );

  @override
  double calcularAluguelFinal() {
    return valorAluguel * 0.95;
  }

  @override
  Map<String, dynamic> toMap() {
    final mapa = super.toMap();
    mapa['tipoClasse'] = 'PecaAvulsa';
    mapa['tipoPeca'] = tipoPeca;
    return mapa;
  }

  factory PecaAvulsa.fromMap(Map<String, dynamic> mapa) {
    return PecaAvulsa(
      id: mapa['id'],
      nome: mapa['nome'],
      categoriaEvento: mapa['categoriaEvento'],
      status: mapa['status'] ?? 'Disponível',
      observacao: mapa['observacao'],
      valorAluguel: (mapa['valorAluguel'] as num).toDouble(),
      tipoPeca: mapa['tipoPeca'] ?? 'Peça',
    );
  }
}