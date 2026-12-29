import 'package:tracking/core/utils/json_parser.dart';

class ActivityCategoryModel {
  final Map<String, dynamic> income;
  final Map<String, dynamic> outcome;
  final List<DataActivityCategoryModel> listData;
  final List<DataChartActivityCategoryModel> dataChart;

  ActivityCategoryModel({
    required this.dataChart,
    required this.listData,
    required this.outcome,
    required this.income,
  });

  factory ActivityCategoryModel.fromJson(Map<String, dynamic> json) {
    return ActivityCategoryModel(
      income: parseMap(json["income"]),
      outcome: parseMap(json["outcome"]),
      dataChart: parseList(json["data_chart"])
          .map(
            (item) => DataChartActivityCategoryModel.fromJson(parseMap(item)),
          )
          .toList(),
      listData: parseList(json["list_data"])
          .map((item) => DataActivityCategoryModel.fromJson(parseMap(item)))
          .toList(),
    );
  }
}

class DataActivityCategoryModel {
  final String id;
  final String name;
  final int totalCategory;
  final int totalCount;
  final String imageUrl;

  DataActivityCategoryModel({
    required this.id,
    required this.name,
    required this.totalCategory,
    required this.totalCount,
    required this.imageUrl,
  });

  factory DataActivityCategoryModel.fromJson(Map<String, dynamic> json) {
    return DataActivityCategoryModel(
      id: parseString(json['_id']),
      name: parseString(json['name']),
      totalCategory: parseInt(json['total_category']),
      totalCount: parseInt(json['total_count']),
      imageUrl: parseString(json['image_url']),
    );
  }
}

class DataChartActivityCategoryModel {
  final String date;
  final int income;
  final int outcome;
  final String month;

  DataChartActivityCategoryModel({
    required this.date,
    required this.income,
    required this.outcome,
    required this.month,
  });

  factory DataChartActivityCategoryModel.fromJson(Map<String, dynamic> json) {
    return DataChartActivityCategoryModel(
      date: parseString(json['date']),
      income: parseInt(json['income']),
      outcome: parseInt(json['outcome']),
      month: parseString(json['month']),
    );
  }
}

class CategoryActivityResponse {
  int code;
  bool status;
  String message;
  List<CategoryActivityDataModel> data;

  CategoryActivityResponse({
    required this.code,
    required this.status,
    required this.message,
    required this.data,
  });

  factory CategoryActivityResponse.fromJson(Map<String, dynamic> json) {
    return CategoryActivityResponse(
      code: parseInt(json['_id']),
      status: parseBool(json['description']),
      message: parseString(json['icon']),
      data: parseList(
        json['list_data'],
      ).map((e) => CategoryActivityDataModel.fromJson(parseMap(e))).toList(),
    );
  }
}

class CategoryActivityDataModel {
  final String id;
  final String name;
  final int totalCategory;
  final int totalCount;
  final String imageUrl;

  CategoryActivityDataModel({
    required this.id,
    required this.name,
    required this.totalCategory,
    required this.totalCount,
    required this.imageUrl,
  });

  factory CategoryActivityDataModel.fromJson(Map<String, dynamic> json) {
    return CategoryActivityDataModel(
      id: parseString(json['_id']),
      name: parseString(json['name']),
      totalCategory: parseInt(json['total_category']),
      totalCount: parseInt(json['total_count']),
      imageUrl: parseString(json['image_url']),
    );
  }
}
