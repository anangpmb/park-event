import 'package:intl/intl.dart';

final NumberFormat _idrGroup = NumberFormat.decimalPattern('id_ID');

extension RupiahIntFormatting on int {
  /// Example: 15000.rp => "Rp. 15.000"
  String get rp => 'Rp. ${_idrGroup.format(this)}';

  /// If you need to toggle dot/space:
  String toRupiah({bool dotAfterSymbol = true, bool spaceAfterSymbol = true}) {
    final sym = dotAfterSymbol ? 'Rp.' : 'Rp';
    final sep = spaceAfterSymbol ? ' ' : '';
    return '$sym$sep${_idrGroup.format(this)}';
  }
}