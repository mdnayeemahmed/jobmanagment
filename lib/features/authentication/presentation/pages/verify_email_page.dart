import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:jobmanagment/core/utils/extension.dart';
import 'package:jobmanagment/core/widgets/loading_button.dart';
import 'package:jobmanagment/features/authentication/presentation/bloc/auth_bloc.dart';
import 'package:jobmanagment/features/authentication/presentation/widgets/auth_scaffold.dart';
import 'package:material_ui/material_ui.dart';

class VerifyEmailPage extends StatelessWidget {
  const VerifyEmailPage({super.key});

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    void send(AuthEvent event) => context.read<AuthBloc>().add(event);
    return BlocBuilder<AuthBloc, AuthState>(
      builder: (_, state) => AuthScaffold(
        title: l.verifyTitle,
        subtitle: l.verifySubtitle(state.user?.email ?? ''),
        children: [
          LoadingButton(
            label: l.verifiedContinue,
            loading: state.isBusy,
            onPressed: () => send(const AuthEvent.refreshRequested()),
          ),
          SizedBox(height: 12.h),
          OutlinedButton(
            onPressed: state.isBusy ? null : () => send(const AuthEvent.verificationEmailRequested()),
            child: Text(l.resendEmail),
          ),
          TextButton(onPressed: () => send(const AuthEvent.signOutRequested()), child: Text(l.logout)),
        ],
      ),
    );
  }
}
