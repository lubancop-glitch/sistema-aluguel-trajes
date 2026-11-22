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
}