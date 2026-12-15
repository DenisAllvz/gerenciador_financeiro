# 💰 Grana Certa — Gerenciador Financeiro

Projeto do **Desafio 3** da trilha **Desenvolvimento Mobile** do **Trilhas 3B**.

**Integrante:** Denilson da Silva Alves 

## Descrição

Gerenciador financeiro de terminal feito em **Dart**. Permite registrar receitas e despesas, consultar, filtrar e remover movimentações e ver um resumo financeiro com o saldo e os gastos por categoria. Os dados ficam em memória durante a execução.

O código foi escrito em **inglês** para praticar o idioma. As mensagens do terminal estão em português.

## Funcionalidades

- Cadastro de receitas e despesas (descrição, valor, tipo e categoria), com id único.
- Listagem de todas as movimentações.
- Filtro por tipo (receita/despesa) ou por categoria.
- Remoção pelo id, com atualização dos totais.
- Resumo financeiro com carregamento assíncrono: receitas, despesas, saldo e gastos por categoria.
- Validações: só aceita valores numéricos, positivos e finitos; não aceita descrição ou categoria vazia; trata opções inválidas e ids inexistentes.
- Valores em reais com duas casas decimais (ex.: R$ 1.234,50).
- Categorias padronizadas automaticamente ("transporte" e "TRANSPORTE" viram "Transporte").
- Dados fictícios carregados ao iniciar, para testes.

## Conceitos de Dart utilizados

| Conceito | Onde |
|---|---|
| Classe com atributos e construtor | `Transaction` em `lib/transaction.dart` |
| Enum | `TransactionType` (receita/despesa) |
| Serviço com as regras financeiras | `FinanceService` em `lib/finance_service.dart` |
| List e Map | Lista de movimentações e despesas por categoria |
| Future, async, await, Future.delayed | `loadSummary()` e `showSummary()` |
| try/catch e validação | `lib/input_helper.dart` e `bin/gerenciador_financeiro.dart` |

## Estrutura

```bash
bin/
  gerenciador_financeiro.dart   # main: loop do menu
lib/
  transaction.dart              # classe Transaction + enum TransactionType
  finance_service.dart          # regras financeiras
  input_helper.dart             # leitura e validação das entradas
  menu_actions.dart             # ações de cada opção do menu
  formatters.dart               # formatação em reais
test/
  gerenciador_financeiro_test.dart
```

## Como executar

Requisito: [Dart SDK](https://dart.dev/get-dart) 3.0 ou superior.

```bash
git clone https://github.com/DenisAllvz/gerenciador_financeiro.git
cd gerenciador_financeiro
dart pub get
dart run
```

Para rodar os testes automáticos:

```bash
dart test
```

## Uso de IA

A IA foi utilizada como ferramenta de apoio durante o desenvolvimento do projeto, principalmente para auxiliar na revisão do código e na construção dos testes automatizados.

O auxílio incluiu:
- **Revisão de código:** análise da estrutura, identificação de possíveis erros e sugestões de melhorias na implementação.
- **Testes automatizados:** apoio na elaboração dos casos de teste, definição de cenários e verificação do comportamento das funcionalidades.
- **Apoio ao aprendizado:** esclarecimento de dúvidas sobre conceitos de Dart utilizados no projeto, como classes, enums, List, Map, tratamento de exceções e programação assíncrona.

A implementação, as decisões sobre a estrutura do projeto e os ajustes necessários foram realizados pelo integrante, utilizando as sugestões da IA como suporte.

**Como verifiquei:** executei o programa diversas vezes, testando as funcionalidades do menu e diferentes cenários de entrada, incluindo campos vazios, valores inválidos, números negativos e IDs inexistentes. Também executei os testes automatizados com `dart test`. Durante esse processo, foi identificado um problema na formatação dos valores em reais, relacionado à exibição do símbolo R$, que foi corrigido.

## Vídeo de apresentação

[\[link do vídeo\]](https://drive.google.com/drive/folders/1O5b0Fr_sxRr0nDfRLJowaBy6uYSTQdMk?usp=sharing)