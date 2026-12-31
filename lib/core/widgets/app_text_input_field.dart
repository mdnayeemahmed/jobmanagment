import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:jobmanagment/core/utils/extension.dart';
import 'package:material_ui/material_ui.dart';

/// The app's form field. Password fields get a show/hide button, and [onSubmitted]
/// marks the last field of a form, where the keyboard's action submits.
class AppTextInputField extends StatefulWidget {
  const AppTextInputField({
    super.key,
    required this.controller,
    required this.label,
    this.hint,
    this.obscureText = false,
    this.keyboardType,
    this.validator,
    this.maxLines = 1,
    this.maxLength,
    this.autofillHints,
    this.digitsOnly = false,
    this.enabled = true,
    this.onSubmitted,
  });

  final TextEditingController controller;
  final String label;
  final String? hint;
  final bool obscureText;
  final TextInputType? keyboardType;
  final String? Function(String?)? validator;
  final int maxLines;
  final int? maxLength;
  final Iterable<String>? autofillHints;
  final bool digitsOnly;
  final bool enabled;
  final VoidCallback? onSubmitted;

  @override
  State<AppTextInputField> createState() => _AppTextInputFieldState();
}

class _AppTextInputFieldState extends State<AppTextInputField> {
  late bool _hidden = widget.obscureText;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: 16.h),
      child: TextFormField(
        controller: widget.controller,
        enabled: widget.enabled,
        obscureText: _hidden,
        keyboardType: widget.digitsOnly ? TextInputType.number : widget.keyboardType,
        inputFormatters: widget.digitsOnly ? [FilteringTextInputFormatter.digitsOnly] : null,
        validator: widget.validator,
        maxLines: widget.maxLines,
        maxLength: widget.maxLength,
        autofillHints: widget.autofillHints,
        textInputAction: widget.maxLines > 1
            ? TextInputAction.newline
            : (widget.onSubmitted == null ? TextInputAction.next : TextInputAction.done),
        onFieldSubmitted: widget.onSubmitted == null ? null : (_) => widget.onSubmitted!(),
        autovalidateMode: AutovalidateMode.onUserInteraction,
        decoration: InputDecoration(
          labelText: widget.label,
          hintText: widget.hint,
          alignLabelWithHint: widget.maxLines > 1,
          counterText: '',
          suffixIcon: !widget.obscureText
              ? null
              : IconButton(
                  tooltip: _hidden ? context.l10n.showPassword : context.l10n.hidePassword,
                  icon: Icon(_hidden ? Icons.visibility_outlined : Icons.visibility_off_outlined),
                  onPressed: () => setState(() => _hidden = !_hidden),
                ),
        ),
      ),
    );
  }
}
