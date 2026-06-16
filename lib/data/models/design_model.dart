class DesignModel {
  final String id;
  final String designType;
  final String title;
  final String? imagePath;
  final String? pdfPath;
  final DateTime createdAt;
  final Map<String, dynamic>? settingsJson;

  DesignModel({
    required this.id,
    required this.designType,
    required this.title,
    this.imagePath,
    this.pdfPath,
    required this.createdAt,
    this.settingsJson,
  });

  DesignModel copyWith({
    String? id,
    String? designType,
    String? title,
    String? imagePath,
    String? pdfPath,
    DateTime? createdAt,
    Map<String, dynamic>? settingsJson,
  }) {
    return DesignModel(
      id: id ?? this.id,
      designType: designType ?? this.designType,
      title: title ?? this.title,
      imagePath: imagePath ?? this.imagePath,
      pdfPath: pdfPath ?? this.pdfPath,
      createdAt: createdAt ?? this.createdAt,
      settingsJson: settingsJson ?? this.settingsJson,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'designType': designType,
        'title': title,
        'imagePath': imagePath,
        'pdfPath': pdfPath,
        'createdAt': createdAt.toIso8601String(),
        if (settingsJson != null) 'settingsJson': settingsJson,
      };

  factory DesignModel.fromJson(Map<String, dynamic> json) {
    return DesignModel(
      id: json['id'] as String,
      designType: json['designType'] as String,
      title: json['title'] as String? ?? 'Untitled',
      imagePath: json['imagePath'] as String?,
      pdfPath: json['pdfPath'] as String?,
      createdAt: DateTime.parse(json['createdAt'] as String),
      settingsJson: json['settingsJson'] != null
          ? Map<String, dynamic>.from(json['settingsJson'] as Map)
          : null,
    );
  }

  String get typeLabel {
    switch (designType) {
      case 'upi_qr':
        return 'UPI QR';
      case 'payment_poster':
        return 'Payment Poster';
      case 'business_card':
        return 'Business Card';
      case 'whatsapp_qr':
        return 'WhatsApp QR';
      case 'offer_poster':
        return 'Offer Poster';
      default:
        return designType;
    }
  }
}
