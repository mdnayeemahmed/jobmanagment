import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:jobmanagment/core/utils/app_snackbar.dart';
import 'package:jobmanagment/core/utils/extension.dart';
import 'package:jobmanagment/core/widgets/hero_panel.dart';
import 'package:jobmanagment/features/authentication/presentation/bloc/auth_bloc.dart';
import 'package:material_ui/material_ui.dart';

/// The common frame of the signed-out pages; also reports results.
class AuthScaffold extends StatelessWidget {
  const AuthScaffold({super.key, required this.title, required this.subtitle, required this.children});
  final String title;
  final String subtitle;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return BlocListener<AuthBloc, AuthState>(
      listenWhen: (a, b) => a.isBusy && !b.isBusy,
      listener: (context, state) {
        // Pages below this one in the stack must not repeat the message.
        if (!(ModalRoute.of(context)?.isCurrent ?? true)) return;
        final failure = state.failure;
        if (failure != null) AppSnackbar.failure(context, failure);
        switch (state.notice) {
          case AuthNotice.verificationSent:
            AppSnackbar.success(context, context.l10n.verificationSent);
          case AuthNotice.resetSent:
            AppSnackbar.success(context, context.l10n.resetSent);
          case AuthNotice.stillUnverified:
            AppSnackbar.info(context, context.l10n.stillUnverified);
          case null:
            break;
        }
      },
      child: Scaffold(
        body: SingleChildScrollView(
          physics: const ClampingScrollPhysics(),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              HeroPanel(
                radius: 0,
                padding: const EdgeInsets.fromLTRB(24, 20, 24, 40),
                child: _heading(context),
              ),
              // The form's rounded edge, on top of the green.
              ColoredBox(
                color: context.color.hero,
                child: Container(
                  height: 36,
                  decoration: BoxDecoration(
                    color: Theme.of(context).scaffoldBackgroundColor,
                    borderRadius: const BorderRadius.vertical(top: Radius.circular(36)),
                  ),
                ),
              ),
              _form(context),
            ],
          ),
        ),
      ),
    );
  }

  Widget _heading(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Row(
        children: [
          if (Navigator.canPop(context)) ...[
            const BackButton(color: Colors.white),
            const SizedBox(width: 4),
          ] else ...[
            const BrandMark(),
            const SizedBox(width: 12),
          ],
          Expanded(
            child: Text(
              context.l10n.appTitle,
              style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w700),
            ),
          ),
        ],
      ),
      SizedBox(height: 84.h),
      Text(
        title,
        style: Theme.of(context).textTheme.headlineMedium?.copyWith(fontSize: 36, color: Colors.white),
      ),
      const SizedBox(height: 10),
      Text(subtitle, style: const TextStyle(fontSize: 15.5, height: 1.45, color: Color(0xCCFFFFFF))),
    ],
  );

  Widget _form(BuildContext context) => SafeArea(
    top: false,
    child: Padding(
      padding: const EdgeInsets.fromLTRB(24, 0, 24, 24),
      child: Align(
        alignment: Alignment.topCenter,
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 480),
          child: AutofillGroup(
            child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: children),
          ),
        ),
      ),
    ),
  );
}
