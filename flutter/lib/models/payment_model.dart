// lib/models/payment_model.dart

class PaymentModel {
  final int id;
  final String menuName;
  final double amount;
  final String method;
  final String status; // pending | approved | rejected
  final String? proofUrl;
  final String? bankAccountInfo;
  final String? qrCodeUrl;
  final String? rejectReason;

  PaymentModel({
    required this.id,
    required this.menuName,
    required this.amount,
    required this.method,
    required this.status,
    this.proofUrl,
    this.bankAccountInfo,
    this.qrCodeUrl,
    this.rejectReason,
  });

  factory PaymentModel.fromJson(Map<String, dynamic> json) {
    return PaymentModel(
      id: json['id'] as int? ?? 0,
      menuName: json['menu_name']?.toString() ?? '',
      amount: double.tryParse(json['amount']?.toString() ?? '0') ?? 0,
      method: json['method']?.toString() ?? '',
      status: json['status']?.toString() ?? 'pending',
      proofUrl: json['proof']?.toString(),
      bankAccountInfo: json['bank_account_info']?.toString(),
      qrCodeUrl: json['qr_code_url']?.toString(),
      rejectReason: json['reject_reason']?.toString(),
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'menu_name': menuName,
    'amount': amount,
    'method': method,
    'status': status,
    'proof': proofUrl,
    'bank_account_info': bankAccountInfo,
    'qr_code_url': qrCodeUrl,
    'reject_reason': rejectReason,
  };

  bool get isPending => status == 'pending';
  bool get isApproved => status == 'approved';
  bool get isRejected => status == 'rejected';
  bool get hasProof => proofUrl != null && proofUrl!.isNotEmpty;

  String get formattedAmount =>
      'Rp ${amount.toStringAsFixed(0).replaceAllMapped(RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'), (m) => '${m[1]}.')}';

  String get methodLabel {
    switch (method) {
      case 'bank_transfer':
        return 'Transfer Bank';
      case 'qr_code':
        return 'QRIS';
      default:
        return method;
    }
  }

  String get statusLabel {
    switch (status) {
      case 'pending':
        return 'Menunggu Verifikasi';
      case 'approved':
        return 'Disetujui';
      case 'rejected':
        return 'Ditolak';
      default:
        return status;
    }
  }
}
