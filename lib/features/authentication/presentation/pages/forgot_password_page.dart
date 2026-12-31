import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:jobmanagment/core/utils/extension.dart';
import 'package:jobmanagment/core/utils/validators.dart';
import 'package:jobmanagment/core/widgets/app_text_input_field.dart';
import 'package:jobmanagment/core/widgets/loading_button.dart';
import 'package:jobmanagment/features/authentication/presentation/bloc/auth_bloc.dart';
import 'package:jobmanagment/features/authentication/presentation/widgets/auth_scaffold.dart';
import 'package:material_ui/material_ui.dart';

class ForgotPasswordPage extends StatefulWidget {
  const ForgotPasswordPage({super.key});

  @override
  State<ForgotPasswordPage> createState() => _ForgotPasswordPageState();
}

class _ForgotPasswordPageState extends State<ForgotPasswordPage> {
  final _form = GlobalKey<FormState>();
  final _email = TextEditingController();

  @override
  void dispose() {
    _email.dispose();
    super.dispose();
  }

  void _submit() {
    if (!_form.currentState!.validate()) return;
    context.read<AuthBloc>().add(AuthEvent.passwordResetRequested(_email.text));
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    return AuthScaffold(
      title: l.resetTitle,
      subtitle: l.resetSubtitle,
      children: [
        Form(
          key: _form,
          child: AppTextInputField(
            controller: _email,
            label: l.email,
            keyboardType: TextInputType.emailAddress,
            validator: Validators(l).email,
            onSubmitted: _submit,
          ),
        ),
        BlocBuilder<AuthBloc, AuthState>(
          builder: (context, state) =>
              LoadingButton(label: l.sendResetLink, loading: state.isBusy, onPressed: _submit),
        ),
      ],
    );
  }
}
