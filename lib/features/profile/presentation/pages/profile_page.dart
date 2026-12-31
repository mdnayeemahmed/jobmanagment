import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:jobmanagment/core/errors/failures.dart';
import 'package:jobmanagment/core/routes/app_routes.dart';
import 'package:jobmanagment/core/utils/app_snackbar.dart';
import 'package:jobmanagment/core/utils/extension.dart';
import 'package:jobmanagment/core/utils/view_status.dart';
import 'package:jobmanagment/core/widgets/common.dart';
import 'package:jobmanagment/core/widgets/state_views.dart';
import 'package:jobmanagment/features/authentication/presentation/bloc/auth_bloc.dart';
import 'package:jobmanagment/features/profile/presentation/bloc/profile_bloc.dart';
import 'package:jobmanagment/features/profile/presentation/widgets/account_tiles.dart';
import 'package:jobmanagment/features/profile/presentation/widgets/profile_header.dart';
import 'package:material_ui/material_ui.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    void load() {
      final user = context.read<AuthBloc>().state.user;
      if (user != null) context.read<ProfileBloc>().add(ProfileEvent.loadRequested(user));
    }

    return Scaffold(
      body: BlocConsumer<ProfileBloc, ProfileState>(
        listenWhen: (a, b) => a.saving && !b.saving && b.failure != null,
        listener: (context, state) {
          if (ModalRoute.of(context)?.isCurrent ?? true) AppSnackbar.failure(context, state.failure!);
        },
        builder: (context, state) {
          final profile = state.profile;
          return ListView(
            padding: EdgeInsets.zero,
            children: [
              if (profile != null)
                ProfileHeader(
                  profile: profile,
                  busy: state.saving,
                  onPhotoTap: () =>
                      context.read<ProfileBloc>().add(const ProfileEvent.photoChangeRequested()),
                )
              else if (state.status == ViewStatus.failure)
                SafeArea(
                  child: FailureView(failure: state.failure ?? const UnknownFailure(), onRetry: load),
                )
              else
                const Padding(padding: EdgeInsets.all(96), child: LoadingView()),
              Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Card(
                      clipBehavior: Clip.antiAlias,
                      child: Column(
                        children: [
                          ListTile(
                            leading: const Icon(Icons.edit_outlined),
                            title: Text(l.editProfile),
                            trailing: const Icon(Icons.chevron_right),
                            enabled: profile != null,
                            onTap: () => context.push(AppRoutes.editProfile),
                          ),
                          ListTile(
                            leading: const Icon(Icons.description_outlined),
                            title: Text(l.myCvs),
                            trailing: const Icon(Icons.chevron_right),
                            onTap: () => context.push(AppRoutes.cvs),
                          ),
                          ListTile(
                            leading: const Icon(Icons.notifications_outlined),
                            title: Text(l.reminderSettings),
                            trailing: const Icon(Icons.chevron_right),
                            onTap: () => context.push(AppRoutes.reminders),
                          ),
                          const Divider(),
                          const AccountTiles(),
                        ],
                      ),
                    ),
                    if (profile != null) ...[
                      ChipSection(title: l.skills, items: profile.skills),
                      TextSection(title: l.qualifications, text: profile.qualifications.join('\n')),
                      TextSection(title: l.workExperience, text: profile.experience.join('\n')),
                      TextSection(title: l.certifications, text: profile.certifications.join('\n')),
                    ],
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
