import 'package:flutter/material.dart';

class DesignSettingsModel {
  final String id;
  final String designType;
  final int primaryColor;
  final int secondaryColor;
  final String layoutStyle;
  final bool showLogo;
  final bool showOwnerName;
  final bool showAddress;
  final bool showMobile;
  final bool showWhatsapp;
  final bool showWebsite;
  final bool showEmail;
  final bool showFooter;
  final bool showUpiQr;
  final bool showWhatsappQr;
  final double qrSize;
  final String posterSize;

  DesignSettingsModel({
    required this.id,
    required this.designType,
    required this.primaryColor,
    required this.secondaryColor,
    required this.layoutStyle,
    this.showLogo = true,
    this.showOwnerName = true,
    this.showAddress = true,
    this.showMobile = true,
    this.showWhatsapp = true,
    this.showWebsite = true,
    this.showEmail = true,
    this.showFooter = true,
    this.showUpiQr = true,
    this.showWhatsappQr = false,
    this.qrSize = 180,
    this.posterSize = 'portrait',
  });

  Color get primary => Color(primaryColor);
  Color get secondary => Color(secondaryColor);

  DesignSettingsModel copyWith({
    String? id,
    String? designType,
    int? primaryColor,
    int? secondaryColor,
    String? layoutStyle,
    bool? showLogo,
    bool? showOwnerName,
    bool? showAddress,
    bool? showMobile,
    bool? showWhatsapp,
    bool? showWebsite,
    bool? showEmail,
    bool? showFooter,
    bool? showUpiQr,
    bool? showWhatsappQr,
    double? qrSize,
    String? posterSize,
  }) {
    return DesignSettingsModel(
      id: id ?? this.id,
      designType: designType ?? this.designType,
      primaryColor: primaryColor ?? this.primaryColor,
      secondaryColor: secondaryColor ?? this.secondaryColor,
      layoutStyle: layoutStyle ?? this.layoutStyle,
      showLogo: showLogo ?? this.showLogo,
      showOwnerName: showOwnerName ?? this.showOwnerName,
      showAddress: showAddress ?? this.showAddress,
      showMobile: showMobile ?? this.showMobile,
      showWhatsapp: showWhatsapp ?? this.showWhatsapp,
      showWebsite: showWebsite ?? this.showWebsite,
      showEmail: showEmail ?? this.showEmail,
      showFooter: showFooter ?? this.showFooter,
      showUpiQr: showUpiQr ?? this.showUpiQr,
      showWhatsappQr: showWhatsappQr ?? this.showWhatsappQr,
      qrSize: qrSize ?? this.qrSize,
      posterSize: posterSize ?? this.posterSize,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'designType': designType,
        'primaryColor': primaryColor,
        'secondaryColor': secondaryColor,
        'layoutStyle': layoutStyle,
        'showLogo': showLogo,
        'showOwnerName': showOwnerName,
        'showAddress': showAddress,
        'showMobile': showMobile,
        'showWhatsapp': showWhatsapp,
        'showWebsite': showWebsite,
        'showEmail': showEmail,
        'showFooter': showFooter,
        'showUpiQr': showUpiQr,
        'showWhatsappQr': showWhatsappQr,
        'qrSize': qrSize,
        'posterSize': posterSize,
      };

  factory DesignSettingsModel.fromJson(Map<String, dynamic> json) {
    return DesignSettingsModel(
      id: json['id'] as String? ?? '',
      designType: json['designType'] as String? ?? '',
      primaryColor: json['primaryColor'] as int? ?? 0xFF3730A3,
      secondaryColor: json['secondaryColor'] as int? ?? 0xFFF59E0B,
      layoutStyle: json['layoutStyle'] as String? ?? 'minimal',
      showLogo: json['showLogo'] as bool? ?? true,
      showOwnerName: json['showOwnerName'] as bool? ?? true,
      showAddress: json['showAddress'] as bool? ?? true,
      showMobile: json['showMobile'] as bool? ?? true,
      showWhatsapp: json['showWhatsapp'] as bool? ?? true,
      showWebsite: json['showWebsite'] as bool? ?? true,
      showEmail: json['showEmail'] as bool? ?? true,
      showFooter: json['showFooter'] as bool? ?? true,
      showUpiQr: json['showUpiQr'] as bool? ?? true,
      showWhatsappQr: json['showWhatsappQr'] as bool? ?? false,
      qrSize: (json['qrSize'] as num?)?.toDouble() ?? 180,
      posterSize: json['posterSize'] as String? ?? 'portrait',
    );
  }
}
