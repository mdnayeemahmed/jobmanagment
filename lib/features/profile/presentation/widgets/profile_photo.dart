import 'dart:typed_data';

import 'package:jobmanagment/core/widgets/monogram.dart';
import 'package:jobmanagment/features/profile/domain/entities/user_profile.dart';
import 'package:material_ui/material_ui.dart';

/// The round profile photo, or the initials when there is none.
class ProfilePhoto extends StatefulWidget {
  const ProfilePhoto({super.key, required this.profile, required this.size});
  final UserProfile profile;
  final double size;

  @override
  State<ProfilePhoto> createState() => _ProfilePhotoState();
}

class _ProfilePhotoState extends State<ProfilePhoto> {
  /// Decoded once per photo, not on every rebuild.
  Uint8List? _bytes;

  @override
  void initState() {
    super.initState();
    _decode();
  }

  @override
  void didUpdateWidget(ProfilePhoto old) {
    super.didUpdateWidget(old);
    if (old.profile.photoUrl != widget.profile.photoUrl) _decode();
  }

  void _decode() {
    final photo = widget.profile.photoUrl;
    _bytes = photo.startsWith('data:') ? Uri.tryParse(photo)?.data?.contentAsBytes() : null;
  }

  @override
  Widget build(BuildContext context) {
    final initials = Monogram(widget.profile.name, size: widget.size, round: true);
    if (_bytes == null) return initials;
    return ClipOval(
      child: Image.memory(
        _bytes!,
        width: widget.size,
        height: widget.size,
        fit: BoxFit.cover,
        gaplessPlayback: true,
        errorBuilder: (_, _, _) => initials,
      ),
    );
  }
}
