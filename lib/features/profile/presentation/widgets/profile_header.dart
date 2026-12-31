import 'package:jobmanagment/core/theme/app_colors.dart';
import 'package:jobmanagment/core/utils/extension.dart';
import 'package:jobmanagment/core/widgets/hero_panel.dart';
import 'package:jobmanagment/features/profile/domain/entities/user_profile.dart';
import 'package:jobmanagment/features/profile/presentation/widgets/profile_photo.dart';
import 'package:material_ui/material_ui.dart';

class ProfileHeader extends StatelessWidget {
  const ProfileHeader({super.key, required this.profile, this.onPhotoTap, this.busy = false});
  final UserProfile profile;
  final VoidCallback? onPhotoTap;
  final bool busy;

  @override
  Widget build(BuildContext context) => HeroPanel(
    padding: const EdgeInsets.fromLTRB(20, 24, 20, 28),
    child: Column(
      children: [
        Semantics(
          button: onPhotoTap != null,
          label: onPhotoTap == null ? null : context.l10n.changePhoto,
          child: InkWell(
            onTap: busy ? null : onPhotoTap,
            customBorder: const CircleBorder(),
            child: _photo(),
          ),
        ),
        const SizedBox(height: 14),
        Text(
          profile.name,
          textAlign: TextAlign.center,
          style: Theme.of(context).textTheme.headlineSmall?.copyWith(color: Colors.white),
        ),
        const SizedBox(height: 2),
        Text(
          [profile.email, if (profile.phone.isNotEmpty) profile.phone].join('  ·  '),
          textAlign: TextAlign.center,
          style: const TextStyle(color: Color(0xCCFFFFFF)),
        ),
        const SizedBox(height: 14),
        Text(
          context.l10n.profileCompletion(context.percent(profile.completion)),
          style: const TextStyle(fontWeight: FontWeight.w700, color: AppColor.lime),
        ),
      ],
    ),
  );

  /// The photo inside a ring that closes as the profile is completed.
  Widget _photo() => SizedBox.square(
    dimension: 104,
    child: Stack(
      alignment: Alignment.center,
      children: [
        SizedBox.square(
          dimension: 104,
          child: CircularProgressIndicator(
            value: busy ? null : profile.completion,
            strokeWidth: 5,
            strokeCap: StrokeCap.round,
            color: AppColor.lime,
            backgroundColor: Colors.white24,
          ),
        ),
        ProfilePhoto(profile: profile, size: 86),
        const Align(
          alignment: Alignment.bottomRight,
          child: CircleAvatar(
            radius: 16,
            backgroundColor: AppColor.lime,
            child: Icon(Icons.photo_camera, size: 17, color: AppColor.forest),
          ),
        ),
      ],
    ),
  );
}
