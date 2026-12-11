import 'package:http/http.dart' as http;
import 'package:tracking/models/chart_categories_periode_model.dart';
import 'package:tracking/services/auth_service.dart';
import 'package:tracking/utils/http_helper.dart';

class ChartCategoryService {
  Future<ChartCategoriesPeriodeProps> getChartCategoriesPeriode(
    String periodeFilter,
  ) async {
    final headers = await AuthService().authTokenHeaders('json');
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
