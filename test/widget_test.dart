import 'package:flutter_test/flutter_test.dart';
import 'package:upi_card_maker/core/constants/app_constants.dart';

void main() {
  test('App name is set correctly', () {
    expect(AppConstants.appName, 'PayCard Maker');
  });
}
