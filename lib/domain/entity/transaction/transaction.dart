class TransactionModelList {
  final List<TransactionModel>? data;

  TransactionModelList({this.data});

  factory TransactionModelList.fromJson(List<dynamic> json) {
    List<TransactionModel> data =
        json.map((e) => TransactionModel.fromJson(e)).toList();
    return TransactionModelList(data: data);
  }
}

class TransactionModel {
  String? id;
  String? gameNumber;
  String? type;
  String? createdDate;
  double? insuranceAmount;
  double? capitalAmount;
  double? rate;
  double? result;
  double? captureBalance;
  double? bankerValue;
  double? playerValue;
  bool isWin;

  TransactionModel({
    this.id,
    this.gameNumber,
    this.createdDate,
    this.type,
    this.insuranceAmount,
    this.capitalAmount,
    this.captureBalance,
    this.bankerValue,
    this.playerValue,
    this.rate,
    this.result,
    this.isWin = false,
  });

  factory TransactionModel.fromJson(Map<String, dynamic> json) {
    return TransactionModel(
      id: json['id'],
      gameNumber: json['game_Number__c'],
      type: json['type__c'],
      insuranceAmount: json['insurance_Amount__c'],
      capitalAmount: json['capital_Amount__c'],
      rate: json['rate__c'],
      result: json['result__c'],
      isWin: json['is_Win__c'],
      createdDate: json['createdDate'],
      captureBalance: json['capture_Balance__c'],
      bankerValue: json['banker_Value__c'],
      playerValue: json['player_Value__c'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'game_Number__c': gameNumber,
      'type__c': type,
      'insurance_Amount__c': insuranceAmount,
      'capital_Amount__c': capitalAmount,
      'rate__c': rate,
      'result__c': result,
      'is_Win__c': isWin,
      'createdDate': createdDate,
      'capture_Balance__c': captureBalance,
      'banker_Value__c': bankerValue,
      'player_Value__c': playerValue,
    };
  }
}

class TITransactionParam {
  double insuranceAmount;
  double rate;
  double captureBalance;
  double bankerValue;
  double playerValue;
  String gameNumber;
  String type;
  String programId;
  bool isWin;

  TITransactionParam({
    required this.insuranceAmount,
    required this.rate,
    required this.gameNumber,
    required this.type,
    required this.programId,
    required this.isWin,
    required this.captureBalance,
    required this.playerValue,
    required this.bankerValue,
  });

  Map<String, dynamic> toJson() {
    return {
      'insurance_Amount__c': insuranceAmount,
      'rate__c': rate,
      'game_Number__c': gameNumber,
      'type__c': type,
      'program__c': programId,
      'is_Win__c': isWin,
      'capture_Balance__c': captureBalance,
      'banker_Value__c': bankerValue,
      'player_Value__c': playerValue,
    };
  }
}

class CapitalParam {
  double capitalAmount;
  String programId;

  CapitalParam({
    required this.capitalAmount,
    required this.programId,
  });

  Map<String, dynamic> toJson() {
    return {
      'capital_Amount__c': capitalAmount,
      'program__c': programId,
    };
  }
}
