import 'transaction.dart';

class FinancialSummary {
  final double totalIncome;
  final double totalExpense;
  final double balance;
  final Map<String, double> expensesByCategory;

  FinancialSummary({
    required this.totalIncome,
    required this.totalExpense,
    required this.balance,
    required this.expensesByCategory,
  });
}

class FinanceService {
  final List<Transaction> _transactions = [];
  int _nextId = 1;

  List<Transaction> get transactions => List.unmodifiable(_transactions);

  Transaction addTransaction({
    required String description,
    required double amount,
    required TransactionType type,
    required String category,
  }) {
    if (description.trim().isEmpty) {
      throw ArgumentError('A descrição não pode ficar vazia.');
    }
    if (category.trim().isEmpty) {
      throw ArgumentError('A categoria não pode ficar vazia.');
    }
    if (amount.isNaN || amount.isInfinite || amount <= 0) {
      throw ArgumentError('O valor precisa ser um número positivo e finito.');
    }

    final transaction = Transaction(
      id: _nextId++,
      description: description.trim(),
      amount: amount,
      type: type,
      category: _normalizeCategory(category),
    );
    _transactions.add(transaction);
    return transaction;
  }

  List<Transaction> filterByType(TransactionType type) {
    return _transactions.where((t) => t.type == type).toList();
  }

  List<Transaction> filterByCategory(String category) {
    final searched = category.trim().toLowerCase();
    return _transactions
        .where((t) => t.category.toLowerCase() == searched)
        .toList();
  }

  bool removeById(int id) {
    final index = _transactions.indexWhere((t) => t.id == id);
    if (index == -1) {
      return false;
    }
    _transactions.removeAt(index);
    return true;
  }

  double get totalIncome => _sumByType(TransactionType.income);
  double get totalExpense => _sumByType(TransactionType.expense);
  double get balance => totalIncome - totalExpense;

  Map<String, double> expensesByCategory() {
    final Map<String, double> totals = {};
    for (final t in _transactions) {
      if (t.type == TransactionType.expense) {
        totals[t.category] = (totals[t.category] ?? 0) + t.amount;
      }
    }
    return totals;
  }

  Future<FinancialSummary> loadSummary() async {
    await Future.delayed(const Duration(seconds: 2));
    return FinancialSummary(
      totalIncome: totalIncome,
      totalExpense: totalExpense,
      balance: balance,
      expensesByCategory: expensesByCategory(),
    );
  }

  void loadSampleData() {
    addTransaction(description: 'Salário', amount: 2500, type: TransactionType.income, category: 'Trabalho');
    addTransaction(description: 'Freela de stories', amount: 400, type: TransactionType.income, category: 'Trabalho');
    addTransaction(description: 'Supermercado', amount: 620.35, type: TransactionType.expense, category: 'Alimentação');
    addTransaction(description: 'Gasolina', amount: 250, type: TransactionType.expense, category: 'Transporte');
    addTransaction(description: 'Lanche', amount: 35.90, type: TransactionType.expense, category: 'alimentação');
  }

  double _sumByType(TransactionType type) {
    return _transactions
        .where((t) => t.type == type)
        .fold(0.0, (sum, t) => sum + t.amount);
  }

  String _normalizeCategory(String category) {
    final text = category.trim().toLowerCase();
    return text[0].toUpperCase() + text.substring(1);
  }
}