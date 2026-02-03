class RentModel {
  String id;
  String tenantName;
  String roomNo;
  double amount;
  int dueDay;
  bool paid;

  RentModel({
    required this.id,
    required this.tenantName,
    required this.roomNo,
    required this.amount,
    required this.dueDay,
    this.paid = false,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'tenantName': tenantName,
      'roomNo': roomNo,
      'amount': amount,
      'dueDay': dueDay,
      'paid': paid,
    };
  }

  factory RentModel.fromMap(Map map) {
    return RentModel(
      id: map['id'],
      tenantName: map['tenantName'],
      roomNo: map['roomNo'],
      amount: map['amount'],
      dueDay: map['dueDay'],
      paid: map['paid'],
    );
  }
}
