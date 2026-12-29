import 'package:tracking/core/utils/json_parser.dart';

class TransactionDaum {
  String sId;
  bool isPaid;
  int totalAmount;
  String note;
  String transactionCode;
  String categoryName;
  String typeName;
  String createdAt;
  String date;
  int month;

  TransactionDaum({
    required this.sId,
    required this.transactionCode,
    required this.isPaid,
    required this.totalAmount,
    required this.note,
    required this.categoryName,
    required this.typeName,
    required this.createdAt,
    required this.date,
    required this.month,
  });

  factory TransactionDaum.fromJson(Map<String, dynamic> json) {
    return TransactionDaum(
      sId: parseString(json['_id']),
      transactionCode: parseString(json['transaction_code']),
      totalAmount: parseInt(json['total_amount']),
      isPaid: parseBool(json['is_paid']),
      note: parseString(json['note']),
      categoryName: parseString(json['category_name']),
      typeName: parseString(json['type_name']),
      createdAt: parseString(json['createdAt']),
      date: parseString(json['date']),
      month: parseInt(json['month']),
    );
  }
}

// class WalletId {
//   String sId;
//   String walletName;
//   // String currency_id;

//   WalletId({
//     required this.sId,
//     required this.walletName,
//   });

//   factory WalletId.fromJson(Map<String, dynamic> json) {
//     return WalletId(
//       sId: json['_id'],
//       walletName: json['wallet_name'],
//     );
//   }
// }

class TransactionModelProps {
  bool success;
  String message;
  List<TransactionDaum> data;

  TransactionModelProps({
    required this.success,
    required this.message,
    required this.data,
  });

  factory TransactionModelProps.fromJson(Map<String, dynamic> json) {
    return TransactionModelProps(
      success: parseBool(json["success"]),
      message: parseString(json["message"]),
      data: parseList(
        json["data"],
      ).map((item) => TransactionDaum.fromJson(parseMap(item))).toList(),
    );
  }
}

class TransactionPeriodeModelProps {
  bool success;
  String message;
  List<PeriodeProp> data;

  TransactionPeriodeModelProps({
    required this.success,
    required this.message,
    required this.data,
  });

  factory TransactionPeriodeModelProps.fromJson(Map<String, dynamic> json) {
    return TransactionPeriodeModelProps(
      success: parseBool(json["success"]),
      message: parseString(json["message"]),
      data: parseList(
        json["data"],
      ).map((item) => PeriodeProp.fromJson(parseMap(item))).toList(),
    );
  }
}

class PeriodeProp {
  String periode;
  int income;
  int expense;
  int totalCategory;
  List<TransactionDaum> listData;

  PeriodeProp({
    required this.periode,
    required this.income,
    required this.expense,
    required this.listData,
    required this.totalCategory,
  });

  factory PeriodeProp.fromJson(Map<String, dynamic> json) {
    return PeriodeProp(
      periode: parseString(json["periode"]),
      income: parseInt(json["income"]),
      expense: parseInt(json["expense"]),
      totalCategory: parseInt(json["total_category"]),
      listData: parseList(
        json["list_data"],
      ).map((item) => TransactionDaum.fromJson(parseMap(item))).toList(),
    );
  }
}
