import 'package:http/http.dart' as http;
import 'package:tracking/core/network/auth_headers.dart';
import 'package:tracking/core/network/http_helper.dart';
import 'package:tracking/features/profile/models/user_model.dart';

class UserService {
  Future<UserModelProps> getUserProfile() async {
    final headers = await authHeaders();
    final response = await http
        .get(apiUri('/user/profile'), headers: headers)
        .timeout(kRequestTimeout);

    return UserModelProps.fromJson(decodeResponse(response));
  }
}
