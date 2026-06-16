import 'package:upi_card_maker/core/utils/app_dialog.dart';

class DeleteConfirmDialog {
  static Future<bool> show({required String itemName}) {
    return AppDialog.confirmDelete(
      title: 'Delete Design',
      message: 'Are you sure you want to delete "$itemName"?',
    );
  }
}
