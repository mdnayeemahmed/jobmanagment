import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:jobmanagment/core/utils/app_snackbar.dart';
import 'package:jobmanagment/core/utils/extension.dart';
import 'package:jobmanagment/core/utils/validators.dart';
import 'package:jobmanagment/core/widgets/app_text_input_field.dart';
import 'package:jobmanagment/core/widgets/hero_panel.dart';
import 'package:jobmanagment/core/widgets/loading_button.dart';
import 'package:jobmanagment/features/profile/domain/entities/user_profile.dart';
import 'package:jobmanagment/features/profile/presentation/bloc/profile_bloc.dart';
import 'package:jobmanagment/features/profile/presentation/widgets/list_editor.dart';
import 'package:material_ui/material_ui.dart';

class EditProfilePage extends StatefulWidget {
  const EditProfilePage({super.key});

  @override
  State<EditProfilePage> createState() => _EditProfilePageState();
}

class _EditProfilePageState extends State<EditProfilePage> {
  final _form = GlobalKey<FormState>();
  late UserProfile _draft =
      context.read<ProfileBloc>().state.profile ?? const UserProfile(uid: '', name: '', email: '');
  late final _name = TextEditingController(text: _draft.name);
  late final _phone = TextEditingController(text: _draft.phone);

  @override
  void dispose() {
    _name.dispose();
    _phone.dispose();
    super.dispose();
  }

  void _save() {
    if (!_form.currentState!.validate()) return;
    context.read<ProfileBloc>().add(
      ProfileEvent.saveRequested(_draft.copyWith(name: _name.text.trim(), phone: _phone.text.trim())),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final validate = Validators(l);
    return BlocListener<ProfileBloc, ProfileState>(
      listenWhen: (a, b) => a.saving && !b.saving,
      listener: (context, state) {
        if (state.failure != null) return AppSnackbar.failure(context, state.failure!);
        AppSnackbar.success(context, l.profileSaved);
        context.pop();
      },
      child: Scaffold(
        appBar: heroAppBar(context, title: l.editProfile),
        body: Form(
          key: _form,
          child: ListView(
            padding: const EdgeInsets.fromLTRB(16, 24, 16, 24),
            children: [
              AppTextInputField(
                controller: _name,
                label: l.fullName,
                maxLength: 100,
                validator: validate.required,
              ),
              AppTextInputField(
                controller: _phone,
                label: l.phone,
                keyboardType: TextInputType.phone,
                validator: validate.optionalPhone,
              ),
              ListEditor(
                label: l.skills,
                items: _draft.skills,
                onChanged: (v) => setState(() => _draft = _draft.copyWith(skills: v)),
              ),
              ListEditor(
                label: l.qualifications,
                hint: l.qualificationsHint,
                items: _draft.qualifications,
                onChanged: (v) => setState(() => _draft = _draft.copyWith(qualifications: v)),
              ),
              ListEditor(
                label: l.workExperience,
                hint: l.workExperienceHint,
                items: _draft.experience,
                onChanged: (v) => setState(() => _draft = _draft.copyWith(experience: v)),
              ),
              ListEditor(
                label: l.certifications,
                items: _draft.certifications,
                onChanged: (v) => setState(() => _draft = _draft.copyWith(certifications: v)),
              ),
              BlocBuilder<ProfileBloc, ProfileState>(
                builder: (_, state) =>
                    LoadingButton(label: l.saveChanges, loading: state.saving, onPressed: _save),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
