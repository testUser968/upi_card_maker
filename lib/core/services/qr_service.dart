class QrService {
  QrService._();

  static String buildUpiUri({
    required String upiId,
    required String payeeName,
    String? amount,
    String? note,
  }) {
    final params = <String, String>{
      'pa': upiId.trim(),
      'pn': payeeName.trim(),
      'cu': 'INR',
    };
    if (amount != null && amount.trim().isNotEmpty) {
      params['am'] = amount.trim();
    }
    if (note != null && note.trim().isNotEmpty) {
      params['tn'] = note.trim();
    }
    final query = params.entries
        .map((e) => '${e.key}=${Uri.encodeComponent(e.value)}')
        .join('&');
    return 'upi://pay?$query';
  }

  static String buildWhatsAppUri(String phoneNumber) {
    final cleaned = phoneNumber.replaceAll(RegExp(r'[^0-9]'), '');
    final number = cleaned.startsWith('91') ? cleaned : '91$cleaned';
    return 'https://wa.me/$number';
  }
}
