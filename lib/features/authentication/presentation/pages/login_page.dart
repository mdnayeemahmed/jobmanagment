import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:jobmanagment/core/routes/app_routes.dart';
import 'package:jobmanagment/core/utils/extension.dart';
import 'package:jobmanagment/core/utils/validators.dart';
import 'package:jobmanagment/core/widgets/app_text_input_field.dart';
import 'package:jobmanagment/core/widgets/loading_button.dart';
import 'package:jobmanagment/features/authentication/presentation/bloc/auth_bloc.dart';
import 'package:jobmanagment/features/authentication/presentation/widgets/auth_scaffold.dart';
import 'package:material_ui/material_ui.dart';

/// Used by both roles: the router opens the right home after sign-in.
class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _form = GlobalKey<FormState>();
  final _email = TextEditingController();
  final _password = TextEditingController();

  @override
  void dispose() {
    _email.dispose();
    _password.dispose();
    super.dispose();
  }

  void _submit() {
    if (!_form.currentState!.validate()) return;
    context.read<AuthBloc>().add(AuthEvent.signInRequested(_email.text, _password.text));
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final validate = Validators(l);
    return AuthScaffold(
      title: l.loginTitle,
      subtitle: l.loginSubtitle,
      children: [
        Form(
          key: _form,
          child: Column(
            children: [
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
                autofillHints: const [AutofillHints.password],
                validator: validate.password,
                onSubmitted: _submit,
              ),
            ],
          ),
        ),
        Align(
          alignment: Alignment.centerRight,
          child: TextButton(
            onPressed: () => context.push(AppRoutes.forgotPassword),
            child: Text(l.forgotPassword),
          ),
        ),
        SizedBox(height: 8.h),
        BlocBuilder<AuthBloc, AuthState>(
          builder: (_, state) => LoadingButton(label: l.login, loading: state.isBusy, onPressed: _submit),
        ),
        SizedBox(height: 12.h),
        TextButton(onPressed: () => context.push(AppRoutes.register), child: Text(l.noAccount)),
      ],
    );
  }
}
