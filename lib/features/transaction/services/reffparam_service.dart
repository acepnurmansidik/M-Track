import 'package:http/http.dart' as http;
import 'package:tracking/core/network/auth_headers.dart';
import 'package:tracking/core/network/http_helper.dart';
import 'package:tracking/features/transaction/models/refparameter_model.dart';

class ReffparamService {
  Future<ReffParamModelProps> getReffParam() async {
    final headers = await authHeaders();
    final response = await http
        .get(apiUri('/ref-parameter/?type=cashflow_type'), headers: headers)
        .timeout(kRequestTimeout);

    return ReffParamModelProps.fromJson(decodeResponse(response));
  }
}
