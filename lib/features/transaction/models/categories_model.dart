import 'package:tracking/core/utils/json_parser.dart';

class CategoriesModelProps {
  bool success;
  String message;
  List<CategoryDaum> data;

  CategoriesModelProps({
    required this.success,
    required this.message,
    required this.data,
  });

  factory CategoriesModelProps.fromJson(Map<String, dynamic> json) {
    return CategoriesModelProps(
      success: parseBool(json["success"]),
      message: parseString(json["message"]),
      data: parseList(
        json["data"],
      ).map((item) => CategoryDaum.fromJson(parseMap(item))).toList(),
    );
  }
}

class CategoryDaum {
  int totalAmount;
  String category;
  String typeName;

  CategoryDaum({
    required this.totalAmount,
    required this.category,
    required this.typeName,
  });

  factory CategoryDaum.fromJson(Map<String, dynamic> json) {
    return CategoryDaum(
      totalAmount: parseInt(json["total_amount"]),
      category: parseString(json["category"]),
      typeName: parseString(json["type_name"]),
    );
  }
}
