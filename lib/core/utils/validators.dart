import 'package:upi_card_maker/core/constants/app_strings.dart';

class Validators {
  Validators._();

  static final RegExp _upiRegex =
      RegExp(r'^[a-zA-Z0-9.\-_]{2,256}@[a-zA-Z]{2,64}$');
  static final RegExp _emailRegex =
      RegExp(r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$');
  static final RegExp _mobileRegex = RegExp(r'^[6-9]\d{9}$');

  static String? businessName(String? value) {
    if (value == null || value.trim().isEmpty) {
      return AppStrings.businessNameRequired;
    }
    return null;
  }

  static String? ownerName(String? value) {
    if (value == null || value.trim().isEmpty) {
      return AppStrings.ownerNameRequired;
    }
    return null;
  }

  static String? upiId(String? value) {
    if (value == null || value.trim().isEmpty) {
      return AppStrings.upiIdRequired;
    }
    if (!_upiRegex.hasMatch(value.trim())) {
      return AppStrings.invalidUpiId;
    }
    return null;
  }

  static String? mobile(String? value) {
    if (value == null || value.trim().isEmpty) {
      return AppStrings.mobileRequired;
    }
    final cleaned = value.replaceAll(RegExp(r'[^0-9]'), '');
    if (!_mobileRegex.hasMatch(cleaned)) {
      return AppStrings.invalidMobile;
    }
    return null;
  }

  static String? emailOptional(String? value) {
    if (value == null || value.trim().isEmpty) return null;
    if (!_emailRegex.hasMatch(value.trim())) {
      return AppStrings.invalidEmail;
    }
    return null;
  }

  static String? websiteOptional(String? value) {
    if (value == null || value.trim().isEmpty) return null;
    final url = value.trim();
    final withScheme = url.startsWith('http') ? url : 'https://$url';
    final uri = Uri.tryParse(withScheme);
    if (uri == null || !uri.hasAuthority) {
      return AppStrings.invalidWebsite;
    }
    return null;
  }
}
