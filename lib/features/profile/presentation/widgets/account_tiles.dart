import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:jobmanagment/core/localization/locale_cubit.dart';
import 'package:jobmanagment/core/utils/extension.dart';
import 'package:jobmanagment/core/widgets/common.dart';
import 'package:jobmanagment/features/authentication/presentation/bloc/auth_bloc.dart';
import 'package:material_ui/material_ui.dart';

/// Language and logout, shared by both roles.
class AccountTiles extends StatelessWidget {
  const AccountTiles({super.key});

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    return Column(
      children: [
        ListTile(
          leading: const Icon(Icons.language),
          title: Text(l.language),
          trailing: DropdownButton<String>(
            value: context.watch<LocaleCubit>().state.languageCode,
            underline: const SizedBox.shrink(),
            items: const [
              DropdownMenuItem(value: 'en', child: Text('English')),
              DropdownMenuItem(value: 'bn', child: Text('বাংলা')),
            ],
            onChanged: (code) => context.read<LocaleCubit>().setLocale(code!),
          ),
        ),
        ListTile(
          leading: const Icon(Icons.logout),
          title: Text(l.logout),
          onTap: () async {
            final bloc = context.read<AuthBloc>();
            final yes = await confirm(context, title: l.logout, message: l.logoutMessage, action: l.logout);
            if (yes) bloc.add(const AuthEvent.signOutRequested());
          },
        ),
      ],
    );
  }
}
