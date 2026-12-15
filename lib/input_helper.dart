import 'dart:io';

String readText(String prompt) {
  stdout.write(prompt);
  return stdin.readLineSync()?.trim() ?? '';
}

String readRequiredText(String prompt) {
  while (true) {
    final text = readText(prompt);
    if (text.isNotEmpty) {
      return text;
    }
    print('⚠️  Esse campo não pode ficar vazio. Tente de novo.');
  }
}

double readPositiveAmount(String prompt) {
  while (true) {
    final input = readText(prompt).replaceAll(',', '.');
    try {
      final value = double.parse(input);
      if (value.isNaN || value.isInfinite || value <= 0) {
        throw FormatException('Valor fora do permitido');
      }
      return value;
    } on FormatException {
      print('⚠️  Digite um número positivo. Ex.: 150 ou 150,90');
    }
  }
}

int? readInt(String prompt) {
  return int.tryParse(readText(prompt));
}