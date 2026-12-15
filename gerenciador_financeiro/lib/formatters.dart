String formatCurrency (double value){
  final sign = value < 0 ? '-' : '';
  final parts = value.abs().toStringAsFixed(2).split('.');
  final integerPart = parts[0];
  final decimalPart = parts[1];

  final buffer = StringBuffer();
  for (var i = 0; i<integerPart.length; i++){
    buffer.write(integerPart[i]);
    final digitsLeft = integerPart.length - i - 1;
    if (digitsLeft > 0 && digitsLeft % 3 == 0) {
      buffer.write('.');
    }
  }
  return '$sign${buffer.toString()},$decimalPart';
}