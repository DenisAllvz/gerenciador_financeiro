import 'package:gerenciador_financeiro/finance_service.dart';
import 'package:gerenciador_financeiro/formatters.dart';
import 'package:gerenciador_financeiro/transaction.dart';
import 'package:test/test.dart';

void main() {
  test('calculates totals and balance', () {
    final service = FinanceService();
    service.addTransaction(description: 'Salário', amount: 1000, type: TransactionType.income, category: 'Trabalho');
    service.addTransaction(description: 'Mercado', amount: 300, type: TransactionType.expense, category: 'Alimentação');

    expect(service.totalIncome, 1000);
    expect(service.totalExpense, 300);
    expect(service.balance, 700);
  });

  test('removing updates the totals', () {
    final service = FinanceService();
    final t = service.addTransaction(description: 'Uber', amount: 25, type: TransactionType.expense, category: 'Transporte');

    expect(service.removeById(t.id), isTrue);
    expect(service.totalExpense, 0);
    expect(service.removeById(999), isFalse);
  });

  test('groups expenses by category', () {
    final service = FinanceService();
    service.addTransaction(description: 'Mercado', amount: 100, type: TransactionType.expense, category: 'alimentação');
    service.addTransaction(description: 'Lanche', amount: 20, type: TransactionType.expense, category: 'Alimentação ');

    expect(service.expensesByCategory(), {'Alimentação': 120});
  });

  test('rejects invalid data', () {
    final service = FinanceService();
    expect(() => service.addTransaction(description: '', amount: 10, type: TransactionType.income, category: 'X'), throwsArgumentError);
    expect(() => service.addTransaction(description: 'X', amount: -5, type: TransactionType.income, category: 'X'), throwsArgumentError);
  });

  test('formats as Brazilian currency', () {
    expect(formatCurrency(1234.5), 'R\$ 1.234,50');
    expect(formatCurrency(-80), '-R\$ 80,00');
  });
}