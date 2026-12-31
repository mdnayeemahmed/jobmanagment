import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:jobmanagment/l10n/app_localizations_bn.dart';
import 'package:jobmanagment/l10n/app_localizations_en.dart';

void main() {
  setUpAll(initializeDateFormatting);

  test('countdowns use the digits of the chosen language', () {
    expect(AppLocalizationsEn().daysLeft(12), contains('12'));
    expect(AppLocalizationsBn().daysLeft(12), contains('১২'));
    expect(AppLocalizationsBn().hoursLeft(5), contains('৫'));
  });
}
