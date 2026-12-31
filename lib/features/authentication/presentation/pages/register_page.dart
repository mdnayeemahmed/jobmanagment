import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:jobmanagment/core/utils/extension.dart';
import 'package:jobmanagment/core/utils/validators.dart';
import 'package:jobmanagment/core/widgets/app_text_input_field.dart';
import 'package:jobmanagment/core/widgets/loading_button.dart';
import 'package:jobmanagment/features/authentication/presentation/bloc/auth_bloc.dart';
import 'package:jobmanagment/features/authentication/presentation/widgets/auth_scaffold.dart';
import 'package:material_ui/material_ui.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final _form = GlobalKey<FormState>();
  final _name = TextEditingController();
  final _email = TextEditingController();
  final _password = TextEditingController();
  final _confirm = TextEditingController();

  @override
  void dispose() {
    for (final c in [_name, _email, _password, _confirm]) {
      c.dispose();
    }
    super.dispose();
  }

  void _submit() {
    if (!_form.currentState!.validate()) return;
    context.read<AuthBloc>().add(AuthEvent.signUpRequested(_name.text, _email.text, _password.text));
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final validate = Validators(l);
    return AuthScaffold(
      title: l.registerTitle,
      subtitle: l.registerSubtitle,
      children: [
        Form(
          key: _form,
          child: Column(
            children: [
              AppTextInputField(
                controller: _name,
                label: l.fullName,
                maxLength: 100,
                autofillHints: const [AutofillHints.name],
                validator: validate.required,
              ),
              AppTextInputField(
                controller: _email,
                label: l.email,
                keyboardType: TextInputType.emailAddress,
                autofillHints: const [AutofillHints.email],
                validator: validate.email,
              ),
              AppTextInputField(
                controller: _password,
                label: l.password,
                obscureText: true,
                autofillHints: const [AutofillHints.newPassword],
                validator: validate.newPassword,
              ),
              AppTextInputField(
                controller: _confirm,
                label: l.confirmPassword,
                obscureText: true,
                validator: (v) => validate.confirmPassword(v, _password.text),
                onSubmitted: _submit,
              ),
            ],
          ),
        ),
        BlocBuilder<AuthBloc, AuthState>(
          builder: (_, state) => LoadingButton(label: l.register, loading: state.isBusy, onPressed: _submit),
        ),
        TextButton(onPressed: () => context.pop(), child: Text(l.haveAccount)),
      ],
    );
  }
}
