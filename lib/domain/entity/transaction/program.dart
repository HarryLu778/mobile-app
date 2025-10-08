class ProgramModelList {
  final List<ProgramModel>? data;

  ProgramModelList({this.data});

  factory ProgramModelList.fromJson(List<dynamic> json) {
    List<ProgramModel> data =
        json.map((e) => ProgramModel.fromJson(e)).toList();
    return ProgramModelList(data: data);
  }
}

class ProgramModel {
  String? id;
  String? name;
  String? createdDate;
  String? cardNumber;
  double? winLoss;
  double? capital;
  AccountInfo? accountInfo;

  ProgramModel({
    this.id,
    this.name,
    this.winLoss,
    this.createdDate,
    this.cardNumber,
    this.capital,
    this.accountInfo,
  });

  factory ProgramModel.fromJson(Map<String, dynamic> json) {
    return ProgramModel(
      id: json['id'],
      name: json['name'],
      winLoss: json['tI_Win_Loss__c'],
      capital: json['vcc_Capital_Buy_In_Included_Voided__c'],
      createdDate: json['createdDate'],
      cardNumber: json['card_Number__c'],
      accountInfo: json['account__r'] != null
          ? AccountInfo.fromJson(json['account__r'])
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'tI_Win_Loss__c': winLoss,
      'createdDate': createdDate,
      'vcc_Capital_Buy_In_Included_Voided__c': capital,
      'card_Number__c': cardNumber,
      'account__r': accountInfo?.toJson(),
    };
  }
}

class AccountInfo {
  String? groupCode;
  String? name;
  String? preferredName;

  AccountInfo({this.groupCode, this.name, this.preferredName});

  factory AccountInfo.fromJson(Map<String, dynamic> json) {
    return AccountInfo(
      groupCode: json['group_Code__c'],
      preferredName: json['preferred_Name__c'],
      name: json['name'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'group_Code__c': groupCode,
      'preferred_Name__c': preferredName,
      'name': name,
    };
  }
}
