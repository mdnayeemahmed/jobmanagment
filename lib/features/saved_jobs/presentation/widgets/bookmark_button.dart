import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:jobmanagment/core/utils/extension.dart';
import 'package:jobmanagment/features/jobs/domain/entities/job.dart';
import 'package:jobmanagment/features/saved_jobs/presentation/bloc/saved_job_bloc.dart';
import 'package:material_ui/material_ui.dart';

class BookmarkButton extends StatelessWidget {
  const BookmarkButton({super.key, required this.job, this.savedColor});
  final Job job;
  final Color? savedColor;

  @override
  Widget build(BuildContext context) => BlocSelector<SavedJobBloc, SavedJobState, bool>(
    selector: (state) => state.isSaved(job.id),
    builder: (context, saved) => IconButton(
      tooltip: saved ? context.l10n.unsave : context.l10n.save,
      icon: Icon(saved ? Icons.bookmark : Icons.bookmark_outline),
      color: saved ? savedColor ?? context.color.primary : null,
      onPressed: () => context.read<SavedJobBloc>().add(SavedJobEvent.toggled(job)),
    ),
  );
}
