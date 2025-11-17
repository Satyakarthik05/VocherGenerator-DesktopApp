class VoucherData {
  final String voucherNo;
  final String date;
  final String paidTo;
  final String remarks;
  final String amount;
  final String words;

  VoucherData({
    required this.voucherNo,
    required this.date,
    required this.paidTo,
    required this.remarks,
    required this.amount,
    required this.words,
  });

  Map<String, dynamic> toJson() {
    return {
      'voucherNo': voucherNo,
      'date': date,
      'paidTo': paidTo,
      'remarks': remarks,
      'amount': amount,
      'words': words,
    };
  }

  factory VoucherData.fromJson(Map<String, dynamic> json) {
    return VoucherData(
      voucherNo: json['voucherNo'] ?? '',
      date: json['date'] ?? '',
      paidTo: json['paidTo'] ?? '',
      remarks: json['remarks'] ?? '',
      amount: json['amount'] ?? '',
      words: json['words'] ?? '',
    );
  }
}