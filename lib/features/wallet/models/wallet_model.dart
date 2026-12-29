import 'package:tracking/core/utils/json_parser.dart';

class WalletModelProps {
  bool success;
  String message;
  List<WalletDaum> data;

  WalletModelProps({
    required this.success,
    required this.message,
    required this.data,
  });

  factory WalletModelProps.fromJson(Map<String, dynamic> json) {
    return WalletModelProps(
      success: parseBool(json["success"]),
      message: parseString(json["message"]),
      data: parseList(
        json["data"],
      ).map((item) => WalletDaum.fromJson(parseMap(item))).toList(),
    );
  }
}

class WalletDaum {
  final String id;
  final String vaNumber;
  final String number;
  final String exp;
  final String walletName;
  final String ownerName;
  final String styleCard;
  final CurrencyId currencyId;
  final int amount;

  WalletDaum({
    required this.id,
    required this.vaNumber,
    required this.number,
    required this.exp,
    required this.amount,
    required this.walletName,
    required this.ownerName,
    required this.styleCard,
    required this.currencyId,
  });

  factory WalletDaum.fromJson(Map<String, dynamic> json) {
    return WalletDaum(
      id: parseString(json['_id']),
      vaNumber: parseString(json['va_number']),
      number: parseString(json['number']),
      exp: parseString(json['exp']),
      styleCard: parseString(json['style_card']),
      walletName: parseString(json['wallet_name']),
      amount: parseInt(json['amount']),
      ownerName: parseString(json['owner_name']),
      currencyId: CurrencyId.fromJson(parseMap(json['currency_id'])),
    );
  }
}

class CurrencyId {
  String? id;
  String? value;
  String? description;

  CurrencyId({this.id, this.value, this.description});

  factory CurrencyId.fromJson(Map<String, dynamic> json) {
    return CurrencyId(
      id: json['_id']?.toString(),
      value: json['value']?.toString(),
      description: json['description']?.toString(),
    );
  }
}
