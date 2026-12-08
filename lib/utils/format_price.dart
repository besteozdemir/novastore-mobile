String formatPrice(double price) {
  final parts = price.toStringAsFixed(2).split('.');
  final lira = parts.first.replaceAllMapped(
    RegExp(r'\B(?=(\d{3})+(?!\d))'),
    (_) => '.',
  );
  final fraction = parts.last == '00' ? '' : ',${parts.last}';
  return '$lira$fraction TL';
}
