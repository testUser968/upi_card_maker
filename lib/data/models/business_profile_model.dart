class BusinessProfileModel {
  final String id;
  final String businessName;
  final String ownerName;
  final String category;
  final String upiId;
  final String mobileNumber;
  final String whatsappNumber;
  final String email;
  final String website;
  final String instagram;
  final String address;
  final String? logoPath;
  final DateTime createdAt;
  final DateTime updatedAt;

  BusinessProfileModel({
    required this.id,
    required this.businessName,
    required this.ownerName,
    required this.category,
    required this.upiId,
    required this.mobileNumber,
    required this.whatsappNumber,
    required this.email,
    required this.website,
    required this.instagram,
    required this.address,
    this.logoPath,
    required this.createdAt,
    required this.updatedAt,
  });

  BusinessProfileModel copyWith({
    String? id,
    String? businessName,
    String? ownerName,
    String? category,
    String? upiId,
    String? mobileNumber,
    String? whatsappNumber,
    String? email,
    String? website,
    String? instagram,
    String? address,
    String? logoPath,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return BusinessProfileModel(
      id: id ?? this.id,
      businessName: businessName ?? this.businessName,
      ownerName: ownerName ?? this.ownerName,
      category: category ?? this.category,
      upiId: upiId ?? this.upiId,
      mobileNumber: mobileNumber ?? this.mobileNumber,
      whatsappNumber: whatsappNumber ?? this.whatsappNumber,
      email: email ?? this.email,
      website: website ?? this.website,
      instagram: instagram ?? this.instagram,
      address: address ?? this.address,
      logoPath: logoPath ?? this.logoPath,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'businessName': businessName,
        'ownerName': ownerName,
        'category': category,
        'upiId': upiId,
        'mobileNumber': mobileNumber,
        'whatsappNumber': whatsappNumber,
        'email': email,
        'website': website,
        'instagram': instagram,
        'address': address,
        'logoPath': logoPath,
        'createdAt': createdAt.toIso8601String(),
        'updatedAt': updatedAt.toIso8601String(),
      };

  factory BusinessProfileModel.fromJson(Map<String, dynamic> json) {
    return BusinessProfileModel(
      id: json['id'] as String,
      businessName: json['businessName'] as String? ?? '',
      ownerName: json['ownerName'] as String? ?? '',
      category: json['category'] as String? ?? 'Other',
      upiId: json['upiId'] as String? ?? '',
      mobileNumber: json['mobileNumber'] as String? ?? '',
      whatsappNumber: json['whatsappNumber'] as String? ?? '',
      email: json['email'] as String? ?? '',
      website: json['website'] as String? ?? '',
      instagram: json['instagram'] as String? ?? '',
      address: json['address'] as String? ?? '',
      logoPath: json['logoPath'] as String?,
      createdAt: DateTime.parse(json['createdAt'] as String),
      updatedAt: DateTime.parse(json['updatedAt'] as String),
    );
  }
}
