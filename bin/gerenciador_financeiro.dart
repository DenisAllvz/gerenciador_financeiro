import 'package:gerenciador_financeiro/finance_service.dart';
import 'package:gerenciador_financeiro/input_helper.dart';
import 'package:gerenciador_financeiro/menu_actions.dart';

Future<void> main() async {
  final service = FinanceService();
  service.loadSampleData();

  printWelcome();

  var isRunning = true;
  while (isRunning) {
    printMenu();
    final option = readText('Escolha uma opção: ');

    try {
      switch (option) {
        case '1':
          registerTransaction(service);
        case '2':
          listTransactions(service.transactions, 'TODAS AS MOVIMENTAÇÕES');
        case '3':
          filterTransactions(service);
        case '4':
          removeTransaction(service);
        case '5':
          await showSummary(service);
        case '0':
          isRunning = false;
          print('\n👋 Até logo! Obrigado por usar o $appName.');
        default:
          print('⚠️  Opção inválida. Digite um número de 0 a 5.');
      }
    } on ArgumentError catch (error) {
      print('⚠️  ${error.message}');
    } catch (error) {
      print('❌ Erro inesperado: $error');
    }
  }
}