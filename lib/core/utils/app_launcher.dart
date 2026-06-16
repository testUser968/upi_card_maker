import 'package:url_launcher/url_launcher.dart';

class AppLauncher {
  AppLauncher._();

  static Future<void> openUrl(String url) async {
    final uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }

  static Future<void> openEmail(String email) async {
    await openUrl(email);
  }
}
