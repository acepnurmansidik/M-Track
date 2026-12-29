import 'package:http/http.dart' as http;
import 'package:tracking/models/user_model.dart';
import 'package:tracking/services/auth_service.dart';
import 'package:tracking/utils/http_helper.dart';

class UserService {
  Future<UserModelProps> getUserProfile() async {
    final headers = await AuthService().authTokenHeaders('json');
    final response = await http
        .get(apiUri('/user/profile'), headers: headers)
        .timeout(kRequestTimeout);

    return UserModelProps.fromJson(decodeResponse(response));
  }
}
