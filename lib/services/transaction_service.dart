import 'package:http/http.dart' as http;
import 'package:tracking/models/categories_model.dart';
import 'package:tracking/models/transaction_model.dart';
import 'package:tracking/services/auth_service.dart';
import 'package:tracking/utils/http_helper.dart';

class TransactionService {
  Future<CategoriesModelProps> getCategories() async {
    final headers = await AuthService().authTokenHeaders('json');
    final response = await http
        .get(apiUri('/transaction/category'), headers: headers)
        .timeout(kRequestTimeout);

    return CategoriesModelProps.fromJson(decodeResponse(response));
  }

  Future<TransactionModelProps> getTransactionList() async {
    final headers = await AuthService().authTokenHeaders('json');
    final response = await http
        .get(apiUri('/transaction/list'), headers: headers)
        .timeout(kRequestTimeout);

    return TransactionModelProps.fromJson(decodeResponse(response));
  }

  Future<TransactionPeriodeModelProps> getPeriodeTransaction() async {
    final headers = await AuthService().authTokenHeaders('json');
    final response = await http
        .get(apiUri('/transaction/chart-category'), headers: headers)
        .timeout(kRequestTimeout);

    return TransactionPeriodeModelProps.fromJson(decodeResponse(response));
  }

  Future<void> postTransaction(Map<String, String> body) async {
    final headers = await AuthService().authTokenHeaders('json');
    final response = await http
        .post(apiUri('/transaction'), headers: headers, body: body)
        .timeout(kRequestTimeout);

    decodeResponse(response);
  }

  Future<void> putTransaction(String id, Map<String, String> body) async {
    final headers = await AuthService().authTokenHeaders('json');
    final response = await http
        .put(apiUri('/transaction/$id'), headers: headers, body: body)
        .timeout(kRequestTimeout);

    decodeResponse(response);
  }
}
