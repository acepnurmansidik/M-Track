import 'package:http/http.dart' as http;
import 'package:tracking/models/wallet_model.dart';
import 'package:tracking/services/auth_service.dart';
import 'package:tracking/utils/http_helper.dart';

class WalletService {
  Future<WalletModelProps> getAllWalletUser() async {
    final headers = await AuthService().authTokenHeaders('json');
    final response = await http
        .get(apiUri('/wallet'), headers: headers)
        .timeout(kRequestTimeout);

    return WalletModelProps.fromJson(decodeResponse(response));
  }
}
