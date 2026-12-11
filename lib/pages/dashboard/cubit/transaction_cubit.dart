import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:tracking/models/categories_model.dart';
import 'package:tracking/models/transaction_model.dart';
import 'package:tracking/services/transaction_service.dart';

part 'transaction_state.dart';

class TransactionCubit extends Cubit<TransactionState> {
  TransactionCubit() : super(TransactionInitial());

  Future<void> fetchInitiate() async {
    try {
      emit(TransactionLoading());
      final service = TransactionService();

      // Ketiga request independen, jalankan paralel agar lebih cepat.
      final (
        transactionPeriode,
        categoryTransaction,
        listItemTransaction,
      ) = await (
        service.getPeriodeTransaction(),
        service.getCategories(),
        service.getTransactionList(),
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
      await TransactionService().postTransaction(body);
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
      await TransactionService().putTransaction(id, body);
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
