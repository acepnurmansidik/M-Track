import 'package:http/http.dart' as http;
import 'package:tracking/core/network/auth_headers.dart';
import 'package:tracking/core/network/http_helper.dart';
import 'package:tracking/features/wallet/models/wallet_model.dart';

class WalletService {
  Future<WalletModelProps> getAllWalletUser() async {
    final headers = await authHeaders();
    final response = await http
        .get(apiUri('/wallet'), headers: headers)
        .timeout(kRequestTimeout);

    return WalletModelProps.fromJson(decodeResponse(response));
  }
}
