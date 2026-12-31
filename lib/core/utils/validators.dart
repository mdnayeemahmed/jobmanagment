import 'package:jobmanagment/l10n/app_localizations.dart';

/// Form validation shared by every screen.
class Validators {
  const Validators(this._l);
  final AppLocalizations _l;

  static final _email = RegExp(r'^[^\s@]+@[^\s@]+\.[^\s@]+$');
  static final _phone = RegExp(r'^\+?[0-9 ()-]{6,20}$');

  String? required(String? v) => (v ?? '').trim().isEmpty ? _l.errRequired : null;

  String? email(String? v) => required(v) ?? (_email.hasMatch(v!.trim()) ? null : _l.errEmailInvalid);

  /// For sign-in, where older and shorter passwords must still be accepted.
  String? password(String? v) => (v ?? '').isEmpty ? _l.errRequired : null;

  String? newPassword(String? v) => password(v) ?? (v!.length < 8 ? _l.errPasswordMin : null);

  String? confirmPassword(String? v, String original) =>
      password(v) ?? (v != original ? _l.errPasswordNotMatch : null);

  String? optionalPhone(String? v) {
    final value = (v ?? '').trim();
    return value.isEmpty || _phone.hasMatch(value) ? null : _l.errPhoneInvalid;
  }

  String? wholeNumber(String? v, {int min = 0}) {
    final missing = required(v);
    if (missing != null) return missing;
    final n = int.tryParse(v!.trim());
    return n == null || n < min ? _l.errNumberMin(min) : null;
  }

  String? optionalHttpsLink(String? v) {
    final value = (v ?? '').trim();
    if (value.isEmpty) return null;
    final uri = Uri.tryParse(value);
    return uri != null && uri.scheme == 'https' && uri.host.isNotEmpty ? null : _l.errLinkInvalid;
  }
}
