import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:tracking/models/wallet_model.dart';
import 'package:tracking/services/wallet_service.dart';

part 'wallet_state.dart';

class WalletCubit extends Cubit<WalletState> {
  WalletCubit() : super(WalletInitial());

  Future<void> fetchUserWallet() async {
    try {
      emit(WalletLoading());
      final result = await WalletService().getAllWalletUser();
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
