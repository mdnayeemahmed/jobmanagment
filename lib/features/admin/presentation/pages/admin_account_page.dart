import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:jobmanagment/core/utils/extension.dart';
import 'package:jobmanagment/core/widgets/hero_panel.dart';
import 'package:jobmanagment/features/authentication/presentation/bloc/auth_bloc.dart';
import 'package:jobmanagment/features/profile/presentation/widgets/account_tiles.dart';
import 'package:material_ui/material_ui.dart';

class AdminAccountPage extends StatelessWidget {
  const AdminAccountPage({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: heroAppBar(context, title: context.l10n.navAccount, large: true),
    body: ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Card(
          clipBehavior: Clip.antiAlias,
          child: Column(
            children: [
              ListTile(
                leading: const Icon(Icons.admin_panel_settings_outlined),
                title: Text(context.watch<AuthBloc>().state.user?.email ?? ''),
                subtitle: Text(context.l10n.administrator),
              ),
              const Divider(),
              const AccountTiles(),
            ],
          ),
        ),
      ],
    ),
  );
}
