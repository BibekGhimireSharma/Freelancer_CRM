enum PaymentMethod {
  cash,
  upi,
  bankTransfer,
  card,
}

class PaymentModel {
  final String id;
  final String projectId;
  final double amount;
  final PaymentMethod method;
  final DateTime paymentDate;
  final String notes;
  final DateTime createdAt;

  PaymentModel({
    required this.id,
    required this.projectId,
    required this.amount,
    required this.method,
    required this.paymentDate,
    required this.notes,
    required this.createdAt,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'projectId': projectId,
      'amount': amount,
      'method': method.name,
      'paymentDate': paymentDate.toIso8601String(),
      'notes': notes,
      'createdAt': createdAt.toIso8601String(),
    };
  }

  factory PaymentModel.fromMap(Map<String, dynamic> map) {
    return PaymentModel(
      id: map['id'],
      projectId: map['projectId'],
      amount: (map['amount'] as num).toDouble(),
      method: PaymentMethod.values.firstWhere(
            (e) => e.name == map['method'],
      ),
      paymentDate: DateTime.parse(map['paymentDate']),
      notes: map['notes'] ?? '',
      createdAt: DateTime.parse(map['createdAt']),
    );
  }
}
