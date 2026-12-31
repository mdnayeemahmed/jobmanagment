import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:jobmanagment/core/utils/app_snackbar.dart';
import 'package:jobmanagment/core/utils/extension.dart';
import 'package:jobmanagment/core/utils/view_status.dart';
import 'package:jobmanagment/features/cv_management/presentation/bloc/cv_bloc.dart';
import 'package:material_ui/material_ui.dart';

/// Reports the result of CV uploads, deletions and downloads.
class CvFeedback extends StatelessWidget {
  const CvFeedback({super.key, required this.child});
  final Widget child;

  @override
  Widget build(BuildContext context) => BlocListener<CvBloc, CvState>(
    listenWhen: (a, b) => a.busy && !b.busy,
    listener: (context, state) {
      final failure = state.failure;
      if (failure != null && state.status != ViewStatus.failure) {
        return AppSnackbar.failure(context, failure);
      }
      final l = context.l10n;
      final message = switch (state.notice) {
        CvNotice.uploaded => l.cvUploaded,
        CvNotice.deleted => l.cvDeleted,
        CvNotice.downloaded => l.cvDownloaded,
        null => null,
      };
      if (message != null) AppSnackbar.success(context, message);
    },
    child: child,
  );
}
