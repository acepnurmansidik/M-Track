import 'package:http/http.dart' as http;
import 'package:tracking/core/network/auth_headers.dart';
import 'package:tracking/core/network/http_helper.dart';
import 'package:tracking/features/transaction/models/categories_model.dart';
import 'package:tracking/features/transaction/models/transaction_model.dart';

class TransactionService {
  Future<CategoriesModelProps> getCategories() async {
    final headers = await authHeaders();
    final response = await http
        .get(apiUri('/transaction/category'), headers: headers)
        .timeout(kRequestTimeout);

    return CategoriesModelProps.fromJson(decodeResponse(response));
  }

  Future<TransactionModelProps> getTransactionList() async {
    final headers = await authHeaders();
    final response = await http
        .get(apiUri('/transaction/list'), headers: headers)
        .timeout(kRequestTimeout);

    return TransactionModelProps.fromJson(decodeResponse(response));
  }

  Future<TransactionPeriodeModelProps> getPeriodeTransaction() async {
    final headers = await authHeaders();
    final response = await http
        .get(apiUri('/transaction/chart-category'), headers: headers)
        .timeout(kRequestTimeout);

    return TransactionPeriodeModelProps.fromJson(decodeResponse(response));
  }

  Future<void> postTransaction(Map<String, String> body) async {
    final headers = await authHeaders();
    final response = await http
        .post(apiUri('/transaction'), headers: headers, body: body)
        .timeout(kRequestTimeout);

    decodeResponse(response);
  }

  Future<void> putTransaction(String id, Map<String, String> body) async {
    final headers = await authHeaders();
    final response = await http
        .put(apiUri('/transaction/$id'), headers: headers, body: body)
        .timeout(kRequestTimeout);

    decodeResponse(response);
  }
}
