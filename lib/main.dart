import 'package:flutter/material.dart';
import 'models/traje.dart';
import 'models/traje_completo.dart';
import 'models/peca_avulsa.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Traje> listaTrajes = [
      TrajeCompleto(
        id: 1,
        nome: 'Smoking Clássico Italiano',
        categoriaEvento: 'Casamento',
        valorAluguel: 350.0,
        observacao: 'Acompanha gravata',
        qtdPecas: 3,
        estilo: 'Slim Fit',
      ),
      PecaAvulsa(
        id: 2,
        nome: 'Paletó de Linho',
        categoriaEvento: 'Formatura',
        status: 'Alugado',
        valorAluguel: 150.0,
        tipoPeca: 'Paletó',
      ),
      TrajeCompleto(
        id: 3,
        nome: 'Terno Executivo Premium',
        categoriaEvento: 'Corporativo',
        valorAluguel: 280.0,
        qtdPecas: 2,
        estilo: 'Tradicional',
      ),
      PecaAvulsa(
        id: 4,
        nome: 'Camisa Social Branca',
        categoriaEvento: 'Casamento',
        valorAluguel: 80.0,
        observacao: 'Algodão egípcio',
        tipoPeca: 'Camisa',
      ),
      TrajeCompleto(
        id: 5,
        nome: 'Fraque Inglês',
        categoriaEvento: 'Cerimônia',
        valorAluguel: 450.0,
        qtdPecas: 4,
        estilo: 'Clássico',
      ),
    ];

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          title: const Text('Sistema de Aluguel de Trajes'),
          backgroundColor: Colors.indigo,
          foregroundColor: Colors.white,
        ),
        body: ListView.builder(
          itemCount: listaTrajes.length,
          itemBuilder: (context, index) {
            final traje = listaTrajes[index];
            return Card(
              child: ListTile(
                leading: const Icon(Icons.checkroom),
                title: Text(traje.nome),
                subtitle: Text(
                  '${traje.categoriaEvento} · ${traje.status} · ${traje.observacao ?? 'Sem obs.'}',
                ),
                trailing: Text(
                  'R\$ ${traje.calcularAluguelFinal().toStringAsFixed(2)}',
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}