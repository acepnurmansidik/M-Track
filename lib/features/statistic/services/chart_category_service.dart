import 'package:http/http.dart' as http;
import 'package:tracking/core/network/auth_headers.dart';
import 'package:tracking/core/network/http_helper.dart';
import 'package:tracking/features/statistic/models/chart_categories_periode_model.dart';

class ChartCategoryService {
  Future<ChartCategoriesPeriodeProps> getChartCategoriesPeriode(
    String periodeFilter,
  ) async {
    final headers = await authHeaders();
    final response = await http
        .get(
          apiUri(
            '/transaction/chart-categories-periode'
            '?periode=${Uri.encodeQueryComponent(periodeFilter)}',
          ),
          headers: headers,
        )
        .timeout(kRequestTimeout);

    return ChartCategoriesPeriodeProps.fromJson(decodeResponse(response));
  }
}
