import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'models/traje.dart';
import 'models/traje_completo.dart';
import 'models/peca_avulsa.dart';
import 'telas/tela_detalhes.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});
  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: TelaCatalogoTrajes(),
    );
  }
}

class TelaCatalogoTrajes extends StatefulWidget {
  const TelaCatalogoTrajes({super.key});

  @override
  State<TelaCatalogoTrajes> createState() => _TelaCatalogoTrajesState();
}

class _TelaCatalogoTrajesState extends State<TelaCatalogoTrajes> {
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

  final nomeController = TextEditingController();
  final categoriaController = TextEditingController();
  final valorController = TextEditingController();
  final detalheExtraController = TextEditingController();
  final observacaoController = TextEditingController();

  String tipoSelecionado = 'TrajeCompleto';
  int proximoId = 6;

  @override
  void initState() {
    super.initState();
    carregar();
  }

  Future<void> salvar() async {
    final prefs = await SharedPreferences.getInstance();
    final List mapas = [];
    for (final traje in listaTrajes) {
      mapas.add(traje.toMap());
    }
    await prefs.setString('listaTrajes', jsonEncode(mapas));
    await prefs.setInt('proximoId', proximoId);
  }

  Future<void> carregar() async {
    final prefs = await SharedPreferences.getInstance();
    final texto = prefs.getString('listaTrajes');
    if (texto == null) {
      return;
    }
    final List lista = jsonDecode(texto);
    setState(() {
      listaTrajes.clear();
      for (final mapa in lista) {
        listaTrajes.add(Traje.fromMap(mapa));
      }
      proximoId = prefs.getInt('proximoId') ?? proximoId;
    });
  }

  void mostrarErro(String mensagem) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(mensagem),
        backgroundColor: Colors.red,
      ),
    );
  }

  void adicionar() {
    if (nomeController.text.trim().isEmpty) {
      mostrarErro('Digite o nome do traje.');
      return;
    }
    if (categoriaController.text.trim().isEmpty) {
      mostrarErro('Digite a categoria do evento.');
      return;
    }
    final valor = double.tryParse(valorController.text.replaceAll(',', '.'));
    if (valor == null || valor <= 0) {
      mostrarErro('Digite um valor de aluguel válido maior que zero.');
      return;
    }

    final obs = observacaoController.text.trim().isEmpty
        ? null
        : observacaoController.text.trim();

    setState(() {
      if (tipoSelecionado == 'TrajeCompleto') {
        listaTrajes.add(TrajeCompleto(
          id: proximoId,
          nome: nomeController.text.trim(),
          categoriaEvento: categoriaController.text.trim(),
          valorAluguel: valor,
          observacao: obs,
          qtdPecas: 3,
          estilo: detalheExtraController.text.trim().isEmpty
              ? 'Clássico'
              : detalheExtraController.text.trim(),
        ));
      } else {
        listaTrajes.add(PecaAvulsa(
          id: proximoId,
          nome: nomeController.text.trim(),
          categoriaEvento: categoriaController.text.trim(),
          valorAluguel: valor,
          observacao: obs,
          tipoPeca: detalheExtraController.text.trim().isEmpty
              ? 'Peça Avulsa'
              : detalheExtraController.text.trim(),
        ));
      }
      proximoId++;
    });

    salvar();
    nomeController.clear();
    categoriaController.clear();
    valorController.clear();
    detalheExtraController.clear();
    observacaoController.clear();
  }

  void confirmarExclusao(int index) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Excluir Traje'),
        content: Text('Deseja remover "${listaTrajes[index].nome}" do catálogo?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancelar'),
          ),
          TextButton(
            onPressed: () {
              setState(() {
                listaTrajes.removeAt(index);
              });
              salvar();
              Navigator.pop(context);
            },
            child: const Text('Excluir', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }

  double calcularSomaTotal() {
    double soma = 0;
    for (final traje in listaTrajes) {
      soma += traje.calcularAluguelFinal();
    }
    return soma;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Sistema de Aluguel de Trajes'),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
      ),
      body: Column(
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(12),
            color: Colors.indigo.shade50,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Text(
                  'Total de itens: ${listaTrajes.length}',
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                Text(
                  'Soma do catálogo: R\$ ${calcularSomaTotal().toStringAsFixed(2)}',
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Colors.indigo,
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              children: [
                Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: nomeController,
                        decoration: const InputDecoration(labelText: 'Nome do Traje'),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: TextField(
                        controller: categoriaController,
                        decoration: const InputDecoration(labelText: 'Evento (Ex: Casamento)'),
                      ),
                    ),
                  ],
                ),
                Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: valorController,
                        keyboardType: TextInputType.number,
                        decoration: const InputDecoration(labelText: 'Valor Base (R\$)'),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: DropdownButtonFormField<String>(
                        value: tipoSelecionado,
                        decoration: const InputDecoration(labelText: 'Categoria'),
                        items: const [
                          DropdownMenuItem(
                            value: 'TrajeCompleto',
                            child: Text('Traje Completo (+10%)'),
                          ),
                          DropdownMenuItem(
                            value: 'PecaAvulsa',
                            child: Text('Peça Avulsa (-5%)'),
                          ),
                        ],
                        onChanged: (valor) {
                          setState(() {
                            tipoSelecionado = valor!;
                          });
                        },
                      ),
                    ),
                  ],
                ),
                Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: detalheExtraController,
                        decoration: InputDecoration(
                          labelText: tipoSelecionado == 'TrajeCompleto'
                              ? 'Estilo (Ex: Slim Fit)'
                              : 'Tipo da Peça (Ex: Paletó)',
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: TextField(
                        controller: observacaoController,
                        decoration: const InputDecoration(labelText: 'Observação (opcional)'),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                ElevatedButton(
                  onPressed: adicionar,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.indigo,
                    foregroundColor: Colors.white,
                  ),
                  child: const Text('Cadastrar Traje'),
                ),
              ],
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: listaTrajes.length,
              itemBuilder: (context, index) {
                final traje = listaTrajes[index];
                return Card(
                  child: ListTile(
                    leading: Icon(
                      traje is TrajeCompleto ? Icons.dry_cleaning : Icons.checkroom,
                      color: Colors.indigo,
                    ),
                    title: Text(traje.nome),
                    subtitle: Text(
                      '${traje.categoriaEvento} · ${traje.status} · R\$ ${traje.calcularAluguelFinal().toStringAsFixed(2)}',
                    ),
                    trailing: IconButton(
                      icon: const Icon(Icons.delete, color: Colors.red),
                      onPressed: () => confirmarExclusao(index),
                    ),
                    onTap: () async {
                      await Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => TelaDetalhes(traje: traje),
                        ),
                      );
                      setState(() {});
                      salvar();
                    },
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}