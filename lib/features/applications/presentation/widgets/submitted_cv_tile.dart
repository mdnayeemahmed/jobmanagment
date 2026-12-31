import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:jobmanagment/core/utils/extension.dart';
import 'package:jobmanagment/features/applications/domain/entities/job_application.dart';
import 'package:jobmanagment/features/cv_management/presentation/bloc/cv_bloc.dart';
import 'package:material_ui/material_ui.dart';

/// Downloads the exact file that was sent with the application.
class SubmittedCvTile extends StatelessWidget {
  const SubmittedCvTile({super.key, required this.application});
  final JobApplication application;

  @override
  Widget build(BuildContext context) => BlocBuilder<CvBloc, CvState>(
    builder: (context, state) => Card(
      child: ListTile(
        leading: const Icon(Icons.description_outlined),
        title: Text(application.cvFileName),
        subtitle: Text(context.l10n.submittedCv(application.cvVersion)),
        trailing: state.busy
            ? const SizedBox.square(dimension: 20, child: CircularProgressIndicator(strokeWidth: 2))
            : IconButton(
                tooltip: context.l10n.download,
                icon: const Icon(Icons.download),
                onPressed: () => context.read<CvBloc>().add(
                  CvEvent.downloadRequested(
                    storagePath: application.cvPath,
                    fileName: application.cvFileName,
                  ),
                ),
              ),
      ),
    ),
  );
}
