import 'dart:io';

import 'package:flutter/material.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:upi_card_maker/core/constants/app_constants.dart';
import 'package:upi_card_maker/data/models/business_profile_model.dart';
import 'package:upi_card_maker/data/models/design_settings_model.dart';

class PaymentPosterWidget extends StatelessWidget {
  final BusinessProfileModel profile;
  final DesignSettingsModel settings;
  final String upiUri;
  final bool showWatermark;

  const PaymentPosterWidget({
    super.key,
    required this.profile,
    required this.settings,
    required this.upiUri,
    this.showWatermark = true,
  });

  Size get posterDimensions {
    switch (settings.posterSize) {
      case AppConstants.posterSizeSquare:
        return const Size(400, 400);
      case AppConstants.posterSizeA4:
        return const Size(400, 566);
      default:
        return const Size(400, 520);
    }
  }

  @override
  Widget build(BuildContext context) {
    switch (settings.layoutStyle) {
      case AppConstants.posterStyleFoodShop:
        return _foodShopStyle();
      case AppConstants.posterStyleModern:
        return _modernStyle();
      default:
        return _minimalStyle();
    }
  }

  Widget _foodShopStyle() {
    return Container(
      width: posterDimensions.width,
      height: posterDimensions.height,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [settings.primary, settings.secondary],
        ),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Stack(
        children: [
          Positioned(
            top: -30,
            right: -30,
            child: Icon(Icons.restaurant, size: 120, color: Colors.white.withValues(alpha: 0.1)),
          ),
          Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              children: [
                _logoAndName(Colors.white),
                const SizedBox(height: 8),
                const Text(
                  'Scan & Pay',
                  style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold),
                ),
                const Spacer(),
                _qrBox(),
                const SizedBox(height: 12),
                Text(
                  profile.upiId,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(color: Colors.white70, fontSize: 12),
                ),
                const SizedBox(height: 8),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.2),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const Text('UPI Accepted Here', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600)),
                ),
                const Spacer(),
                _contactInfo(Colors.white),
                const SizedBox(height: 8),
                if (settings.showFooter)
                  const Text('Thank you! Visit again', style: TextStyle(color: Colors.white70, fontSize: 12)),
                if (showWatermark) _watermark(),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _minimalStyle() {
    return Container(
      width: posterDimensions.width,
      height: posterDimensions.height,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: settings.primary, width: 3),
      ),
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            _logoAndName(settings.primary),
            const Divider(height: 24),
            const Text('SCAN & PAY', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, letterSpacing: 2)),
            const Spacer(),
            _qrBox(borderColor: settings.primary),
            const SizedBox(height: 12),
            Text(profile.upiId, style: TextStyle(color: settings.primary, fontWeight: FontWeight.w600)),
            const SizedBox(height: 4),
            Text('UPI Accepted Here', style: TextStyle(color: settings.secondary, fontSize: 13)),
            const Spacer(),
            _contactInfo(settings.primary),
            const SizedBox(height: 8),
            if (settings.showFooter)
              Text('Thank you / Visit again', style: TextStyle(color: Colors.grey.shade600, fontSize: 12)),
            if (showWatermark) _watermark(dark: true),
          ],
        ),
      ),
    );
  }

  Widget _modernStyle() {
    return Container(
      width: posterDimensions.width,
      height: posterDimensions.height,
      decoration: BoxDecoration(
        color: const Color(0xFF1A1A2E),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: settings.primary,
              borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
            ),
            child: _logoAndName(Colors.white),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                children: [
                  const Text('Scan & Pay via UPI', style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.w600)),
                  const Spacer(),
                  _qrBox(),
                  const SizedBox(height: 12),
                  Text(profile.upiId, style: TextStyle(color: settings.secondary, fontSize: 13)),
                  const SizedBox(height: 4),
                  const Text('UPI Accepted Here', style: TextStyle(color: Colors.white54, fontSize: 12)),
                  const Spacer(),
                  _contactInfo(Colors.white70),
                  const SizedBox(height: 8),
                  if (settings.showFooter)
                    const Text('Thank you — Visit again', style: TextStyle(color: Colors.white38, fontSize: 11)),
                  if (showWatermark) _watermark(),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _logoAndName(Color textColor) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        if (settings.showLogo && profile.logoPath != null)
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Image.file(File(profile.logoPath!), width: 48, height: 48, fit: BoxFit.cover),
            ),
          ),
        Flexible(
          child: Column(
            children: [
              Text(
                profile.businessName,
                textAlign: TextAlign.center,
                style: TextStyle(color: textColor, fontSize: 20, fontWeight: FontWeight.bold),
              ),
              if (settings.showOwnerName)
                Text(
                  profile.ownerName,
                  style: TextStyle(color: textColor.withValues(alpha: 0.8), fontSize: 13),
                ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _qrBox({Color? borderColor}) {
    return Container(
      padding: const EdgeInsets.all(5),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: borderColor != null ? Border.all(color: borderColor, width: 2) : null,
      ),
      child: QrImageView(
        data: upiUri,
        version: QrVersions.auto,
        size: 80,
        backgroundColor: Colors.white,
      ),
    );
  }

  Widget _contactInfo(Color color) {
    return Column(
      children: [
        if (settings.showMobile && profile.mobileNumber.isNotEmpty)
          _infoRow(Icons.phone, profile.mobileNumber, color),
        if (settings.showWhatsapp && profile.whatsappNumber.isNotEmpty)
          _infoRow(Icons.chat, 'WA: ${profile.whatsappNumber}', color),
        if (settings.showAddress && profile.address.isNotEmpty)
          _infoRow(Icons.location_on, profile.address, color),
        if (settings.showWebsite && profile.website.isNotEmpty)
          _infoRow(Icons.language, profile.website, color),
        if (settings.showEmail && profile.email.isNotEmpty)
          _infoRow(Icons.email, profile.email, color),
      ],
    );
  }

  Widget _infoRow(IconData icon, String text, Color color) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: 14, color: color),
          const SizedBox(width: 6),
          Flexible(child: Text(text, textAlign: TextAlign.center, style: TextStyle(color: color, fontSize: 11))),
        ],
      ),
    );
  }

  Widget _watermark({bool dark = false}) {
    return Padding(
      padding: const EdgeInsets.only(top: 4),
      child: Text(
        AppConstants.watermarkText,
        style: TextStyle(fontSize: 9, color: dark ? Colors.black26 : Colors.white38),
      ),
    );
  }
}

class BusinessCardWidget extends StatelessWidget {
  final BusinessProfileModel profile;
  final DesignSettingsModel settings;
  final String? upiUri;
  final String? whatsappUri;
  final bool showWatermark;

  const BusinessCardWidget({
    super.key,
    required this.profile,
    required this.settings,
    this.upiUri,
    this.whatsappUri,
    this.showWatermark = true,
  });

  @override
  Widget build(BuildContext context) {
    final isHorizontal = settings.layoutStyle == AppConstants.cardLayoutHorizontal;
    return isHorizontal ? _horizontalCard() : _verticalCard();
  }

  Widget _horizontalCard() {
    return Container(
      width: 480,
      height: 280,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [settings.primary, settings.secondary.withValues(alpha: 0.8)],
        ),
        borderRadius: BorderRadius.circular(16),
        boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.15), blurRadius: 10)],
      ),
      child: Row(
        children: [
          Expanded(
            flex: 3,
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: _cardDetails(Colors.white),
            ),
          ),
          if ((settings.showUpiQr && upiUri != null) || (settings.showWhatsappQr && whatsappUri != null))
            Container(
              width: 140,
              margin: const EdgeInsets.all(16),
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  if (settings.showUpiQr && upiUri != null)
                    QrImageView(data: upiUri!, size: 80, backgroundColor: Colors.white),
                  if (settings.showWhatsappQr && whatsappUri != null) ...[
                    if (settings.showUpiQr && upiUri != null) const SizedBox(height: 8),
                    QrImageView(data: whatsappUri!, size: 60, backgroundColor: Colors.white),
                  ],
                ],
              ),
            ),
        ],
      ),
    );
  }

  Widget _verticalCard() {
    return Container(
      width: 320,
      height: 480,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: settings.primary, width: 2),
      ),
      child: Column(
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: settings.primary,
              borderRadius: const BorderRadius.vertical(top: Radius.circular(14)),
            ),
            child: _cardHeader(Colors.white),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  Expanded(child: _cardDetails(settings.primary)),
                  if ((settings.showUpiQr && upiUri != null) || (settings.showWhatsappQr && whatsappUri != null))
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        if (settings.showUpiQr && upiUri != null)
                          QrImageView(data: upiUri!, size: 70, backgroundColor: Colors.white),
                        if (settings.showWhatsappQr && whatsappUri != null) ...[
                          const SizedBox(width: 12),
                          QrImageView(data: whatsappUri!, size: 70, backgroundColor: Colors.white),
                        ],
                      ],
                    ),
                  if (showWatermark)
                    Text(AppConstants.watermarkText, style: const TextStyle(fontSize: 8, color: Colors.black26)),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _cardHeader(Color color) {
    return Column(
      children: [
        if (settings.showLogo && profile.logoPath != null)
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: Image.file(File(profile.logoPath!), width: 56, height: 56, fit: BoxFit.cover),
          ),
        const SizedBox(height: 8),
        Text(profile.businessName, textAlign: TextAlign.center, style: TextStyle(color: color, fontSize: 18, fontWeight: FontWeight.bold)),
        Text(profile.category, style: TextStyle(color: color.withValues(alpha: 0.8), fontSize: 12)),
      ],
    );
  }

  Widget _cardDetails(Color color) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(profile.ownerName, style: TextStyle(color: color, fontSize: 16, fontWeight: FontWeight.w600)),
        const SizedBox(height: 8),
        if (settings.showMobile && profile.mobileNumber.isNotEmpty)
          _detail(Icons.phone, profile.mobileNumber, color),
        if (settings.showWhatsapp && profile.whatsappNumber.isNotEmpty)
          _detail(Icons.chat, profile.whatsappNumber, color),
        if (settings.showEmail && profile.email.isNotEmpty)
          _detail(Icons.email, profile.email, color),
        if (settings.showWebsite && profile.website.isNotEmpty)
          _detail(Icons.language, profile.website, color),
        if (settings.showAddress && profile.address.isNotEmpty)
          _detail(Icons.location_on, profile.address, color),
      ],
    );
  }

  Widget _detail(IconData icon, String text, Color color) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 3),
      child: Row(
        children: [
          Icon(icon, size: 14, color: color.withValues(alpha: 0.7)),
          const SizedBox(width: 8),
          Expanded(child: Text(text, style: TextStyle(color: color, fontSize: 12))),
        ],
      ),
    );
  }
}

class OfferPosterWidget extends StatelessWidget {
  final String title;
  final String subtitle;
  final String? discount;
  final String? validity;
  final String cta;
  final Color primaryColor;
  final Color secondaryColor;
  final String? upiUri;
  final String? whatsappUri;
  final String businessName;
  final bool showWatermark;
  final String layoutStyle;

  const OfferPosterWidget({
    super.key,
    required this.title,
    required this.subtitle,
    this.discount,
    this.validity,
    required this.cta,
    required this.primaryColor,
    required this.secondaryColor,
    this.upiUri,
    this.whatsappUri,
    required this.businessName,
    this.showWatermark = true,
    this.layoutStyle = AppConstants.offerStyleFestival,
  });

  @override
  Widget build(BuildContext context) {
    if (layoutStyle == AppConstants.offerStyleMinimal) {
      return _minimalStyle();
    }
    return _festivalStyle();
  }

  Widget _festivalStyle() {
    return Container(
      width: 400,
      height: 520,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [primaryColor, secondaryColor],
        ),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Padding(
        padding: const EdgeInsets.all(28),
        child: Column(
          children: [
            Text(businessName, style: const TextStyle(color: Colors.white70, fontSize: 14)),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.2),
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Text('SPECIAL OFFER', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, letterSpacing: 2)),
            ),
            const SizedBox(height: 20),
            Text(title, textAlign: TextAlign.center, style: const TextStyle(color: Colors.white, fontSize: 28, fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            Text(subtitle, textAlign: TextAlign.center, style: const TextStyle(color: Colors.white, fontSize: 18)),
            if (discount != null && discount!.isNotEmpty) ...[
              const SizedBox(height: 16),
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12)),
                child: Text(discount!, style: TextStyle(color: primaryColor, fontSize: 22, fontWeight: FontWeight.bold)),
              ),
            ],
            if (validity != null && validity!.isNotEmpty) ...[
              const SizedBox(height: 12),
              Text(validity!, style: const TextStyle(color: Colors.white70, fontSize: 13)),
            ],
            const Spacer(),
            if (upiUri != null || whatsappUri != null)
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  if (upiUri != null)
                    Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(8)),
                      child: QrImageView(data: upiUri!, size: 80),
                    ),
                  if (whatsappUri != null) ...[
                    const SizedBox(width: 16),
                    Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(8)),
                      child: QrImageView(data: whatsappUri!, size: 80),
                    ),
                  ],
                ],
              ),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 12),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(30),
              ),
              child: Text(cta, style: TextStyle(color: primaryColor, fontSize: 16, fontWeight: FontWeight.bold)),
            ),
            if (showWatermark) ...[
              const SizedBox(height: 8),
              Text(AppConstants.watermarkText, style: const TextStyle(color: Colors.white38, fontSize: 9)),
            ],
          ],
        ),
      ),
    );
  }

  Widget _minimalStyle() {
    return Container(
      width: 400,
      height: 520,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: primaryColor, width: 3),
      ),
      child: Padding(
        padding: const EdgeInsets.all(28),
        child: Column(
          children: [
            Text(businessName.toUpperCase(), style: TextStyle(color: primaryColor, fontSize: 12, letterSpacing: 2, fontWeight: FontWeight.bold)),
            const SizedBox(height: 20),
            Text(title, textAlign: TextAlign.center, style: TextStyle(color: primaryColor, fontSize: 26, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Text(subtitle, textAlign: TextAlign.center, style: const TextStyle(fontSize: 16, color: Color(0xFF64748B))),
            if (discount != null && discount!.isNotEmpty) ...[
              const SizedBox(height: 16),
              Text(discount!, style: TextStyle(color: secondaryColor, fontSize: 24, fontWeight: FontWeight.bold)),
            ],
            if (validity != null && validity!.isNotEmpty)
              Padding(padding: const EdgeInsets.only(top: 8), child: Text(validity!, style: const TextStyle(color: Color(0xFF94A3B8)))),
            const Spacer(),
            if (upiUri != null || whatsappUri != null) _qrRow(),
            const SizedBox(height: 16),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 14),
              decoration: BoxDecoration(color: primaryColor, borderRadius: BorderRadius.circular(12)),
              child: Text(cta, textAlign: TextAlign.center, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
            ),
            if (showWatermark) ...[
              const SizedBox(height: 8),
              Text(AppConstants.watermarkText, style: const TextStyle(fontSize: 9, color: Colors.black26)),
            ],
          ],
        ),
      ),
    );
  }

  Widget _qrRow() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        if (upiUri != null)
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(border: Border.all(color: const Color(0xFFE2E8F0)), borderRadius: BorderRadius.circular(8)),
            child: QrImageView(data: upiUri!, size: 80),
          ),
        if (whatsappUri != null) ...[
          const SizedBox(width: 16),
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(border: Border.all(color: const Color(0xFFE2E8F0)), borderRadius: BorderRadius.circular(8)),
            child: QrImageView(data: whatsappUri!, size: 80),
          ),
        ],
      ],
    );
  }
}

class UpiQrPosterWidget extends StatelessWidget {
  final String payeeName;
  final String upiId;
  final String upiUri;
  final String? amount;
  final String? note;
  final bool showWatermark;
  final Color qrColor;
  final Color backgroundColor;
  final String? logoPath;
  final bool showLogoInCenter;

  const UpiQrPosterWidget({
    super.key,
    required this.payeeName,
    required this.upiId,
    required this.upiUri,
    this.amount,
    this.note,
    this.showWatermark = true,
    this.qrColor = const Color(0xFF3730A3),
    this.backgroundColor = Colors.white,
    this.logoPath,
    this.showLogoInCenter = false,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      width: 360,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: qrColor, width: 2),
        boxShadow: [BoxShadow(color: qrColor.withValues(alpha: 0.15), blurRadius: 20, offset: const Offset(0, 8))],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(payeeName, style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: qrColor)),
          const SizedBox(height: 4),
          Text('Scan & Pay via UPI', style: TextStyle(color: qrColor.withValues(alpha: 0.6))),
          const SizedBox(height: 20),
          Expanded(
            child: QrImageView(
              data: upiUri,
              size: 200,
              backgroundColor: backgroundColor,
              eyeStyle: QrEyeStyle(eyeShape: QrEyeShape.square, color: qrColor),
              dataModuleStyle: QrDataModuleStyle(dataModuleShape: QrDataModuleShape.square, color: qrColor),
              embeddedImage: showLogoInCenter && logoPath != null && File(logoPath!).existsSync()
                  ? FileImage(File(logoPath!))
                  : null,
              embeddedImageStyle: const QrEmbeddedImageStyle(size: Size(40, 40)),
            ),
          ),
          const SizedBox(height: 16),
          Text(upiId, style: TextStyle(fontWeight: FontWeight.w600, color: qrColor)),
          if (amount != null && amount!.isNotEmpty)
            Text('Amount: ₹$amount', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: qrColor)),
          if (note != null && note!.isNotEmpty)
            Text('Note: $note', style: const TextStyle(fontSize: 12, color: Color(0xFF64748B))),
          if (showWatermark) ...[
            const SizedBox(height: 12),
            Text(AppConstants.watermarkText, style: const TextStyle(fontSize: 9, color: Colors.black26)),
          ],
        ],
      ),
    );
  }
}

class WhatsAppQrPosterWidget extends StatelessWidget {
  final String businessName;
  final String phoneNumber;
  final String whatsappUri;
  final bool showWatermark;

  const WhatsAppQrPosterWidget({
    super.key,
    required this.businessName,
    required this.phoneNumber,
    required this.whatsappUri,
    this.showWatermark = true,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 360,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        gradient: const LinearGradient(colors: [Color(0xFF25D366), Color(0xFF128C7E)]),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [BoxShadow(color: const Color(0xFF25D366).withValues(alpha: 0.3), blurRadius: 16, offset: const Offset(0, 6))],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.chat, color: Colors.white, size: 40),
          const SizedBox(height: 12),
          Text(businessName, style: const TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold)),
          const SizedBox(height: 4),
          Text(phoneNumber, style: const TextStyle(color: Colors.white70)),
          const SizedBox(height: 20),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12)),
            child: QrImageView(data: whatsappUri, size: 180, backgroundColor: Colors.white),
          ),
          const SizedBox(height: 16),
          const Text('Scan to chat on WhatsApp', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600)),
          if (showWatermark) ...[
            const SizedBox(height: 12),
            Text(AppConstants.watermarkText, style: TextStyle(fontSize: 9, color: Colors.white.withValues(alpha: 0.5))),
          ],
        ],
      ),
    );
  }
}
