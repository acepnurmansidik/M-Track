import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:tracking/features/transaction/models/categories_model.dart';
import 'package:tracking/features/transaction/models/transaction_model.dart';
import 'package:tracking/features/transaction/services/transaction_service.dart';

part 'transaction_state.dart';

class TransactionViewModel extends Cubit<TransactionState> {
  TransactionViewModel({TransactionService? service})
    : _service = service ?? TransactionService(),
      super(TransactionInitial());

  final TransactionService _service;

  Future<void> fetchInitiate() async {
    try {
      emit(TransactionLoading());

      // Ketiga request independen, jalankan paralel agar lebih cepat.
      final (
        transactionPeriode,
        categoryTransaction,
        listItemTransaction,
      ) = await (
        _service.getPeriodeTransaction(),
        _service.getCategories(),
        _service.getTransactionList(),
      ).wait;

      if (isClosed) return;
      emit(
        TransactionSuccess(
          categoryTransaction: categoryTransaction,
          listItemTransaction: listItemTransaction,
          transactionPeriode: transactionPeriode,
        ),
      );
    } catch (e) {
      if (isClosed) return;
      emit(TransactionFailed(_errorMessage(e)));
    }
  }

  Future<void> createTransaction(Map<String, String> body) async {
    try {
      emit(TransactionLoading());
      await _service.postTransaction(body);
      if (isClosed) return;
      emit(TransactionActionSuccess());
    } catch (e) {
      if (isClosed) return;
      emit(TransactionFailed(_errorMessage(e)));
    }
  }

  Future<void> updateTransaction(String id, Map<String, String> body) async {
    try {
      emit(TransactionLoading());
      await _service.putTransaction(id, body);
      if (isClosed) return;
      emit(TransactionActionSuccess());
    } catch (e) {
      if (isClosed) return;
      emit(TransactionFailed(_errorMessage(e)));
    }
  }

  /// `ParallelWaitError` membungkus error asli, ambil pesan yang relevan.
  String _errorMessage(Object e) {
    if (e is ParallelWaitError) {
      final errors = e.errors;
      if (errors is (AsyncError?, AsyncError?, AsyncError?)) {
        final first = errors.$1 ?? errors.$2 ?? errors.$3;
        if (first != null) return first.error.toString();
      }
    }
    return e.toString();
  }
}
