import 'package:http/http.dart' as http;
import 'package:tracking/services/auth_service.dart';
import 'package:tracking/utils/http_helper.dart';

class ActionService {
  Future<void> delete(String path) async {
    final headers = await AuthService().authTokenHeaders('json');

    final response = await http
        .delete(apiUri(path), headers: headers)
        .timeout(kRequestTimeout);

    decodeResponse(response);
  }
}
