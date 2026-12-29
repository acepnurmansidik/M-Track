import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:tracking/features/wallet/models/wallet_model.dart';
import 'package:tracking/features/wallet/services/wallet_service.dart';

part 'wallet_state.dart';

class WalletViewModel extends Cubit<WalletState> {
  WalletViewModel({WalletService? service})
    : _service = service ?? WalletService(),
      super(WalletInitial());

  final WalletService _service;

  Future<void> fetchUserWallet() async {
    try {
      emit(WalletLoading());
      final result = await _service.getAllWalletUser();
      if (isClosed) return;

      if (result.data.isEmpty) {
        emit(const WalletFailed('Wallet belum tersedia'));
        return;
      }

      // sementara disimpan di state, nextnya disimpan di localstorage
      final walletSelected = result.data.first;

      emit(
        WalletSuccess(
          walletSelected: walletSelected,
          userWallets: result.data,
          walleIdSelected: walletSelected.id,
        ),
      );
    } catch (e) {
      if (isClosed) return;
      emit(WalletFailed(e.toString()));
    }
  }
}
