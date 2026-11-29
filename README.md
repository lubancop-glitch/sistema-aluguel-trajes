# sistema_aluguel_trajes

A new Flutter project.

## Getting Started

This project is a starting point for a Flutter application.

A few resources to get you started if this is your first Flutter project:

- [Learn Flutter](https://docs.flutter.dev/get-started/learn-flutter)
- [Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Flutter learning resources](https://docs.flutter.dev/reference/learning-resources)

For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.
## Integrantes
- Michele Padilha da Costa
- Pérola Santana Lubanco Coelho

## Funcionalidades da E2
- **Cadastro e Persistência:** Formulário completo para cadastrar novos trajes completos ou peças avulsas, salvando automaticamente via `shared_preferences`.
- **Tela de Detalhes:** Exibe o valor base, o valor final calculado pela regra de negócio e permite alternar o status entre *Disponível* e *Alugado*.
- **Extras Implementados:**
  1. **Validação com mensagem de erro:** Impede cadastro com campos vazios ou valores menores/iguais a zero, exibindo alerta em `SnackBar`.
  2. **Resumo no topo:** Exibe em tempo real a quantidade total de trajes cadastrados e a soma do valor final do catálogo.
  3. **Confirmação antes de excluir:** Exibe um `AlertDialog` de confirmação antes de remover um traje.

## Uso de IA (E2)
A inteligência artificial auxiliou na adaptação dos métodos `toMap` e `fromMap` para herança no `shared_preferences`, na estruturação do `AlertDialog` de confirmação e na revisão da navegação entre telas. Todo o código foi compreendido e testado.
