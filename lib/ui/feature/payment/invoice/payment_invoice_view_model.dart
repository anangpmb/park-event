import 'package:flutter/cupertino.dart';
import 'package:park_navigate/config/core/base_cubit.dart';
import 'package:park_navigate/ui/feature/home/home_state.dart' show HomeState;
import 'package:park_navigate/ui/feature/payment/invoice/payment_invoice_state.dart';

class PaymentInvoiceViewModel extends BaseCubit<PaymentInvoiceState> {
  PaymentInvoiceViewModel() {
    load();
  }

  PaymentInvoiceState uiState = PaymentInvoiceState(isTimeout: false, isLoad : false);

  Future<void> load() async {
    try {
      // final user = await _userRepository.getUsers();
      uiState = uiState.copyWith(isLoad: true);
      emitSuccess(uiState);

      await Future.delayed(Duration(seconds: 3));
      uiState = uiState.copyWith(isTimeout: true);
      emitSuccess(uiState);
    } catch (error) {
      emitError(error.toString());
    }
  }

  void resetTimeout(){
    uiState = uiState.copyWith(isTimeout: false);
    emitSuccess(uiState);
  }
}
