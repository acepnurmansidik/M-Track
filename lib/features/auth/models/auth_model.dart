import 'package:tracking/core/utils/json_parser.dart';

class AuthModelDaum {
  final String sId;
  final String name;
  final String? pin;
  final String token;

  AuthModelDaum({
    required this.sId,
    required this.name,
    required this.pin,
    required this.token,
  });

  factory AuthModelDaum.fromJson(Map<String, dynamic> json) {
    return AuthModelDaum(
      sId: parseString(json['_id']),
      name: parseString(json['name']),
      pin: json['pin']?.toString(),
      token: parseString(json['token']),
    );
  }
}

class AuthModelProps {
  bool success;
  String message;
  AuthModelDaum data;

  AuthModelProps({
    required this.success,
    required this.message,
    required this.data,
  });

  factory AuthModelProps.fromJson(Map<String, dynamic> json) {
    return AuthModelProps(
      success: parseBool(json["success"]),
      message: parseString(json["message"]),
      data: AuthModelDaum.fromJson(parseMap(json["data"])),
    );
  }
}
