import 'traje.dart';

class TrajeCompleto extends Traje {
  int qtdPecas;
  String estilo;

  TrajeCompleto({
    required int id,
    required String nome,
    required String categoriaEvento,
    String status = 'Disponível',
    String? observacao,
    required double valorAluguel,
    required this.qtdPecas,
    required this.estilo,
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
    return valorAluguel * 1.10;
  }

  @override
  Map<String, dynamic> toMap() {
    final mapa = super.toMap();
    mapa['tipoClasse'] = 'TrajeCompleto';
    mapa['qtdPecas'] = qtdPecas;
    mapa['estilo'] = estilo;
    return mapa;
  }

  factory TrajeCompleto.fromMap(Map<String, dynamic> mapa) {
    return TrajeCompleto(
      id: mapa['id'],
      nome: mapa['nome'],
      categoriaEvento: mapa['categoriaEvento'],
      status: mapa['status'] ?? 'Disponível',
      observacao: mapa['observacao'],
      valorAluguel: (mapa['valorAluguel'] as num).toDouble(),
      qtdPecas: mapa['qtdPecas'] ?? 2,
      estilo: mapa['estilo'] ?? 'Clássico',
    );
  }
}