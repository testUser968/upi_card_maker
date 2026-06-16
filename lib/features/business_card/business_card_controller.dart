import 'package:get/get.dart';
import 'package:upi_card_maker/core/constants/app_colors.dart';
import 'package:upi_card_maker/core/constants/app_constants.dart';
import 'package:upi_card_maker/core/constants/app_strings.dart';
import 'package:upi_card_maker/core/services/export_service.dart';
import 'package:upi_card_maker/core/services/qr_service.dart';
import 'package:upi_card_maker/core/utils/app_snackbar.dart';
import 'package:upi_card_maker/data/models/design_settings_model.dart';
import 'package:upi_card_maker/data/repositories/business_repository.dart';
import 'package:uuid/uuid.dart';

class BusinessCardController extends GetxController {
  final businessRepo = Get.find<BusinessRepository>();
  final _export = Get.find<ExportService>();
  final _uuid = const Uuid();
  late DesignSettingsModel settings;

  @override
  void onInit() {
    super.onInit();
    settings = DesignSettingsModel(
      id: _uuid.v4(),
      designType: AppConstants.designTypeBusinessCard,
      primaryColor: AppColors.accent.toARGB32(),
      secondaryColor: AppColors.primaryLight.toARGB32(),
      layoutStyle: AppConstants.cardLayoutHorizontal,
      qrSize: 80,
    );
  }

  String? get upiUri {
    final profile = businessRepo.profile.value;
    if (profile == null) return null;
    return QrService.buildUpiUri(upiId: profile.upiId, payeeName: profile.businessName);
  }

  String? get whatsappUri {
    final profile = businessRepo.profile.value;
    if (profile == null || !settings.showWhatsappQr) return null;
    final phone = profile.whatsappNumber.isNotEmpty ? profile.whatsappNumber : profile.mobileNumber;
    if (phone.isEmpty) return null;
    return QrService.buildWhatsAppUri(phone);
  }

  void updateSettings(DesignSettingsModel s) {
    settings = s;
    update();
  }

  Future<void> saveDesign() async => _exportDesign(saveOnly: true);
  Future<void> shareDesign() async {
    final path = await _export.exportPng(fileName: 'card_share_${DateTime.now().millisecondsSinceEpoch}');
    if (path != null) await _export.shareFile(path);
  }

  Future<void> exportPng() async => _exportDesign(format: 'png');
  Future<void> exportPdf() async => _exportDesign(format: 'pdf');

  Future<void> _exportDesign({String? format, bool saveOnly = false}) async {
    final profile = businessRepo.profile.value;
    if (profile == null) {
      AppSnackbar.error('Please set up business profile first');
      return;
    }
    await _export.runExport(() async {
      final fileName = 'business_card_${DateTime.now().millisecondsSinceEpoch}';
      String? imagePath;
      String? pdfPath;

      if (format == 'pdf') {
        pdfPath = await _export.exportPdf(fileName: fileName);
      } else {
        imagePath = await _export.exportPng(fileName: fileName);
      }

      if (imagePath != null || pdfPath != null) {
        await _export.saveDesignRecord(
          designType: AppConstants.designTypeBusinessCard,
          title: 'Card - ${profile.businessName}',
          imagePath: imagePath,
          pdfPath: pdfPath,
          settingsJson: settings.toJson(),
        );
        if (!saveOnly) {
          await _export.showExportSuccessDialog(title: profile.businessName, imagePath: imagePath, pdfPath: pdfPath);
        } else {
          AppSnackbar.success(AppStrings.saveSuccess);
        }
        await _export.showInterstitialIfNeeded();
      }
      return null;
    });
  }
}
