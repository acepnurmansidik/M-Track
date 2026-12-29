import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:tracking/features/statistic/models/chart_categories_periode_model.dart';
import 'package:tracking/features/statistic/services/chart_category_service.dart';

part 'chart_categories_state.dart';

class ChartCategoriesViewModel extends Cubit<ChartCategoriesState> {
  ChartCategoriesViewModel({ChartCategoryService? service})
    : _service = service ?? ChartCategoryService(),
      super(ChartCategoriesInitial());

  final ChartCategoryService _service;

  /// Menyimpan filter terakhir agar response lama (race condition saat user
  /// berpindah filter dengan cepat) tidak menimpa data terbaru.
  String _lastFilter = '';

  Future<void> fetchInitate(String periodeFilter) async {
    _lastFilter = periodeFilter;
    try {
      emit(ChartCategoriesLoading());
      final categoryPeriode = await _service.getChartCategoriesPeriode(
        periodeFilter,
      );
      if (isClosed || periodeFilter != _lastFilter) return;
      emit(ChartCategoriesSuccess(categoryPeriode: categoryPeriode));
    } catch (e) {
      if (isClosed || periodeFilter != _lastFilter) return;
      emit(ChartCategoriesFailed(e.toString()));
    }
  }
}
