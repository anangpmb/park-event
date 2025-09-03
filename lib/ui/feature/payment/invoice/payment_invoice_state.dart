import 'package:freezed_annotation/freezed_annotation.dart';

part 'payment_invoice_state.freezed.dart';
part 'payment_invoice_state.g.dart';

@freezed
abstract class PaymentInvoiceState with _$PaymentInvoiceState {
  const factory PaymentInvoiceState({
    required bool isTimeout,
    required bool isLoad,
  }) = _PaymentInvoiceState;

  factory PaymentInvoiceState.fromJson(Map<String, Object?> json) => _$PaymentInvoiceStateFromJson(json);
}