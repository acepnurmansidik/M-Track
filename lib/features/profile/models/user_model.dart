import 'package:tracking/core/utils/json_parser.dart';

class UserModelProps {
  bool success;
  String message;
  UserModelDaum data;

  UserModelProps({
    required this.success,
    required this.message,
    required this.data,
  });

  factory UserModelProps.fromJson(Map<String, dynamic> json) {
    return UserModelProps(
      success: parseBool(json["success"]),
      message: parseString(json["message"]),
      data: UserModelDaum.fromJson(parseMap(json["data"])),
    );
  }
}

class UserModelDaum {
  final String sId;
  final String name;
  final String deviceToken;
  final String email;
  final String joinedAt;

  UserModelDaum({
    required this.sId,
    required this.name,
    required this.deviceToken,
    required this.email,
    required this.joinedAt,
  });

  factory UserModelDaum.fromJson(Map<String, dynamic> json) {
    return UserModelDaum(
      sId: parseString(json['_id']),
      name: parseString(json['name']),
      deviceToken: parseString(json['device_token']),
      email: parseString(json['email']),
      joinedAt: parseString(json['joined_at']),
    );
  }
}
