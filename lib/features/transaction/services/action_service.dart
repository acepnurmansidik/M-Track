import 'package:http/http.dart' as http;
import 'package:tracking/core/network/auth_headers.dart';
import 'package:tracking/core/network/http_helper.dart';

class ActionService {
  Future<void> delete(String path) async {
    final headers = await authHeaders();

    final response = await http
        .delete(apiUri(path), headers: headers)
        .timeout(kRequestTimeout);

    decodeResponse(response);
  }
}
