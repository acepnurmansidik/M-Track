import 'package:http/http.dart' as http;
import 'package:tracking/models/refparameter_model.dart';
import 'package:tracking/services/auth_service.dart';
import 'package:tracking/utils/http_helper.dart';

class ReffparamService {
  Future<ReffParamModelProps> getReffParam() async {
    final headers = await AuthService().authTokenHeaders('json');
    final response = await http
        .get(apiUri('/ref-parameter/?type=cashflow_type'), headers: headers)
        .timeout(kRequestTimeout);

    return ReffParamModelProps.fromJson(decodeResponse(response));
  }
}
