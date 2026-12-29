import 'package:tracking/core/utils/json_parser.dart';

class ChartCategoriesPeriodeProps {
  bool success;
  String message;
  List<ChartCategoriesPeriodeDaum> data;

  ChartCategoriesPeriodeProps({
    required this.success,
    required this.message,
    required this.data,
  });

  factory ChartCategoriesPeriodeProps.fromJson(Map<String, dynamic> json) {
    return ChartCategoriesPeriodeProps(
      success: parseBool(json["success"]),
      message: parseString(json["message"]),
      data: parseList(json["data"])
          .map((item) => ChartCategoriesPeriodeDaum.fromJson(parseMap(item)))
          .toList(),
    );
  }
}

class ChartCategoriesPeriodeDaum {
  String periode;
  int totalEntertaiment;
  int totalFoodDrink;
  int totalFreelance;
  int totalSalaryMonthly;
  int totalOther;
  int totalInvestment;
  int totalTransportation;
  int totalBonuses;
  int totalShopping;

  ChartCategoriesPeriodeDaum({
    required this.periode,
    required this.totalEntertaiment,
    required this.totalFoodDrink,
    required this.totalFreelance,
    required this.totalSalaryMonthly,
    required this.totalOther,
    required this.totalInvestment,
    required this.totalTransportation,
    required this.totalBonuses,
    required this.totalShopping,
  });

  factory ChartCategoriesPeriodeDaum.fromJson(Map<String, dynamic> json) {
    return ChartCategoriesPeriodeDaum(
      periode: parseString(json["periode"]),
      totalEntertaiment: parseInt(json["total_entertaiment"]),
      totalFoodDrink: parseInt(json["total_food&drink"]),
      totalFreelance: parseInt(json["total_freelance"]),
      totalSalaryMonthly: parseInt(json["total_salarymonthly"]),
      totalOther: parseInt(json["total_other"]),
      totalInvestment: parseInt(json["total_investment"]),
      totalTransportation: parseInt(json["total_transportation"]),
      totalBonuses: parseInt(json["total_bonuses"]),
      totalShopping: parseInt(json["total_shopping"]),
    );
  }
}
