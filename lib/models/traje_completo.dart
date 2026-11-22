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
}