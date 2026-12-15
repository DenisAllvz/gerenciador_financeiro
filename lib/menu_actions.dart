import 'finance_service.dart';
import 'formatters.dart';
import 'input_helper.dart';
import 'transaction.dart';

const appName = '💰 GRANA CERTA';
const divider = '──────────────────────────────────────────────';

void printWelcome() {
  print('\n$divider');
  print('        $appName — Gerenciador Financeiro');
  print(divider);
  print('Bem-vindo! Aqui você controla cada real que entra e sai. 🚀');
}

void printMenu() {
  print('\n$divider');
  print('  MENU');
  print(divider);
  print('  1 - Cadastrar movimentação');
  print('  2 - Listar movimentações');
  print('  3 - Filtrar movimentações');
  print('  4 - Remover movimentação');
  print('  5 - Resumo financeiro');
  print('  0 - Sair');
  print(divider);
}

void registerTransaction(FinanceService service) {
  print('\n➕ NOVA MOVIMENTAÇÃO');
  final type = askType();
  if (type == null) {
    print('⚠️  Tipo inválido. Cadastro cancelado.');
    return;
  }

  final description = readRequiredText('Descrição: ');
  final amount = readPositiveAmount('Valor (R\$): ');
  print('Sugestões: Alimentação, Transporte, Moradia, Lazer, Trabalho');
  final category = readRequiredText('Categoria: ');

  final created = service.addTransaction(
    description: description,
    amount: amount,
    type: type,
    category: category,
  );
  print('✅ Cadastrado com sucesso!');
  print(created);
}

void listTransactions(List<Transaction> transactions, String title) {
  print('\n📋 $title');
  print(divider);
  if (transactions.isEmpty) {
    print('Nenhuma movimentação encontrada.');
    return;
  }
  for (final t in transactions) {
    print(t);
  }
  print(divider);
  print('Total de registros: ${transactions.length}');
}

void filterTransactions(FinanceService service) {
  print('\n🔎 FILTRAR POR:');
  print('  1 - Tipo (receita/despesa)');
  print('  2 - Categoria');
  final choice = readText('Escolha: ');

  switch (choice) {
    case '1':
      final type = askType();
      if (type == null) {
        print('⚠️  Tipo inválido.');
        return;
      }
      listTransactions(service.filterByType(type), 'Movimentações: ${type.label}');
    case '2':
      final category = readRequiredText('Categoria: ');
      listTransactions(service.filterByCategory(category), 'Categoria: $category');
    default:
      print('⚠️  Opção de filtro inválida.');
  }
}

void removeTransaction(FinanceService service) {
  listTransactions(service.transactions, 'MOVIMENTAÇÕES ATUAIS');
  if (service.transactions.isEmpty) {
    return;
  }

  final id = readInt('\nDigite o ID para remover: ');
  if (id == null) {
    print('⚠️  ID inválido: digite apenas números.');
    return;
  }

  final removed = service.removeById(id);
  if (removed) {
    print('🗑️  Movimentação #$id removida. Totais atualizados!');
  } else {
    print('⚠️  Não existe movimentação com o ID #$id.');
  }
}

Future<void> showSummary(FinanceService service) async {
  print('\n⏳ Carregando resumo financeiro...');
  final summary = await service.loadSummary();

  print('\n📊 RESUMO FINANCEIRO');
  print(divider);
  print('🟢 Receitas: ${formatCurrency(summary.totalIncome)}');
  print('🔴 Despesas: ${formatCurrency(summary.totalExpense)}');
  final balanceIcon = summary.balance >= 0 ? '✅' : '⚠️ ';
  print('$balanceIcon Saldo:    ${formatCurrency(summary.balance)}');

  print('\n🏷️  GASTOS POR CATEGORIA');
  if (summary.expensesByCategory.isEmpty) {
    print('Nenhuma despesa cadastrada.');
  } else {
    summary.expensesByCategory.forEach((category, total) {
      print('  • ${category.padRight(14)} ${formatCurrency(total)}');
    });
  }
  print(divider);
}

TransactionType? askType() {
  print('Tipo: 1 - Receita | 2 - Despesa');
  final option = readText('Escolha: ');
  return switch (option) {
    '1' => TransactionType.income,
    '2' => TransactionType.expense,
    _ => null,
  };
}