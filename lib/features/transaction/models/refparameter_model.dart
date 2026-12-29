import 'package:tracking/core/utils/json_parser.dart';

class ReffParamModelProps {
  bool success;
  String message;
  List<ReffParamDaum> data;

  ReffParamModelProps({
    required this.success,
    required this.message,
    required this.data,
  });

  factory ReffParamModelProps.fromJson(Map<String, dynamic> json) {
    return ReffParamModelProps(
      success: parseBool(json["success"]),
      message: parseString(json["message"]),
      data: parseList(
        json["data"],
      ).map((item) => ReffParamDaum.fromJson(parseMap(item))).toList(),
    );
  }
}

class ReffParamDaum {
  final String sId;
  final String value;
  final String type;
  final String description;
  final String createdAt;
  final List<ChildrenDaum> children;

  ReffParamDaum({
    required this.sId,
    required this.value,
    required this.type,
    required this.description,
    required this.createdAt,
    required this.children,
  });

  factory ReffParamDaum.fromJson(Map<String, dynamic> json) {
    return ReffParamDaum(
      sId: parseString(json['_id']),
      value: parseString(json['value']),
      type: parseString(json['type']),
      description: parseString(json['description']),
      createdAt: parseString(json['createdAt']),
      children: parseList(
        json["children"],
      ).map((item) => ChildrenDaum.fromJson(parseMap(item))).toList(),
    );
  }
}

class ChildrenDaum {
  final String sId;
  final String value;
  final String type;

  ChildrenDaum({required this.sId, required this.value, required this.type});

  factory ChildrenDaum.fromJson(Map<String, dynamic> json) {
    return ChildrenDaum(
      sId: parseString(json['_id']),
      value: parseString(json['value']),
      type: parseString(json['type']),
    );
  }
}
