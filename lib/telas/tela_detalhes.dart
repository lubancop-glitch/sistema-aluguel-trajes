import 'package:flutter/material.dart';
import '../models/traje.dart';
import '../models/traje_completo.dart';
import '../models/peca_avulsa.dart';

class TelaDetalhes extends StatefulWidget {
  final Traje traje;

  const TelaDetalhes({super.key, required this.traje});

  @override
  State<TelaDetalhes> createState() => _TelaDetalhesState();
}

class _TelaDetalhesState extends State<TelaDetalhes> {
  @override
  Widget build(BuildContext context) {
    final traje = widget.traje;
    return Scaffold(
      appBar: AppBar(
        title: Text(traje.nome),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Categoria do Evento: ${traje.categoriaEvento}',
              style: const TextStyle(fontSize: 18),
            ),
            const SizedBox(height: 8),
            Text(
              'Status Atual: ${traje.status}',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: traje.status == 'Disponível' ? Colors.green : Colors.red,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Observação: ${traje.observacao ?? 'Nenhuma observação'}',
              style: const TextStyle(fontSize: 18),
            ),
            const SizedBox(height: 8),
            if (traje is TrajeCompleto) ...[
              Text(
                'Tipo: Traje Completo (+10% taxa)',
                style: const TextStyle(fontSize: 18),
              ),
              const SizedBox(height: 8),
              Text(
                'Estilo: ${traje.estilo} (${traje.qtdPecas} peças)',
                style: const TextStyle(fontSize: 18),
              ),
            ],
            if (traje is PecaAvulsa) ...[
              Text(
                'Tipo: Peça Avulsa (-5% desconto)',
                style: const TextStyle(fontSize: 18),
              ),
              const SizedBox(height: 8),
              Text(
                'Tipo de Peça: ${traje.tipoPeca}',
                style: const TextStyle(fontSize: 18),
              ),
            ],
            const Divider(height: 32),
            Text(
              'Valor Base: R\$ ${traje.valorAluguel.toStringAsFixed(2)}',
              style: const TextStyle(fontSize: 16),
            ),
            Text(
              'Valor Final do Aluguel: R\$ ${traje.calcularAluguelFinal().toStringAsFixed(2)}',
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.indigo,
              ),
            ),
            const SizedBox(height: 24),
            ElevatedButton.icon(
              onPressed: () {
                setState(() {
                  traje.alternarStatus();
                });
              },
              icon: const Icon(Icons.swap_horiz),
              label: Text(
                traje.status == 'Disponível'
                    ? 'Marcar como Alugado'
                    : 'Marcar como Disponível',
              ),
            ),
          ],
        ),
      ),
    );
  }
}