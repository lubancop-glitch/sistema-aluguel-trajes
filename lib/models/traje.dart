import 'traje_completo.dart';
import 'peca_avulsa.dart';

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

  void alternarStatus() {
    if (status == 'Disponível') {
      status = 'Alugado';
    } else {
      status = 'Disponível';
    }
  }

  Map<String, dynamic> toMap() {
    return {
      'tipoClasse': 'Traje',
      'id': id,
      'nome': nome,
      'categoriaEvento': categoriaEvento,
      'status': status,
      'observacao': observacao,
      'valorAluguel': _valorAluguel,
    };
  }

  factory Traje.fromMap(Map<String, dynamic> mapa) {
    if (mapa['tipoClasse'] == 'TrajeCompleto') {
      return TrajeCompleto.fromMap(mapa);
    } else if (mapa['tipoClasse'] == 'PecaAvulsa') {
      return PecaAvulsa.fromMap(mapa);
    }
    return Traje(
      id: mapa['id'],
      nome: mapa['nome'],
      categoriaEvento: mapa['categoriaEvento'],
      status: mapa['status'] ?? 'Disponível',
      observacao: mapa['observacao'],
      valorAluguel: (mapa['valorAluguel'] as num).toDouble(),
    );
  }
}