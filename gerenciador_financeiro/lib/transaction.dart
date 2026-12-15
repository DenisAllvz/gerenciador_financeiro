import 'formatters.dart';

enum TransactionType {
  income('Receita'),
  expense('Despesa');

  final String label;
  const TransactionType(this.label);
}

class Transaction {
  final int id;
  final String description;
  final double amount;
  final TransactionType type;
  final String category;

  Transaction({
    required this.id,
    required this.description,
    required this.amount,
    required this.type,
    required this.category,
  });

  @override
  String toString() {
    final icon = type == TransactionType.income ? '🟢' : '🔴';
    return '$icon #${id.toString().padRight(3)} | '
        '${type.label.padRight(7)} | '
        '${formatCurrency(amount).padLeft(13)} | '
        '${category.padRight(12)} | '
        '$description';
  }
}