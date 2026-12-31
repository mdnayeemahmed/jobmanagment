import 'package:intl/intl.dart';
import 'package:jobmanagment/core/theme/app_colors.dart';
import 'package:jobmanagment/l10n/app_localizations.dart';
import 'package:material_ui/material_ui.dart';

extension ContextX on BuildContext {
  /// Section and card headings.
  TextStyle? get heading => Theme.of(this).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800);

  AppLocalizations get l10n => AppLocalizations.of(this);
  AppColor get color => AppColor(this);

  String get _locale => Localizations.localeOf(this).languageCode;

  /// Shows a stored UTC time in the device's local time zone.
  String dateTime(DateTime utc) => DateFormat.yMMMd(_locale).add_jm().format(utc.toLocal());
  String weekday(DateTime utc) => DateFormat.E(_locale).format(utc.toLocal());
  String day(DateTime utc) => DateFormat.d(_locale).format(utc.toLocal());
  String month(DateTime utc) => DateFormat.MMM(_locale).format(utc.toLocal());
  String number(num value) => NumberFormat.decimalPattern(_locale).format(value);
  String percent(double value) => NumberFormat.percentPattern(_locale).format(value);
}
