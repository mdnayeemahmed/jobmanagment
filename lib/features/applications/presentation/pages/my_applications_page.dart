import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:jobmanagment/core/routes/app_routes.dart';
import 'package:jobmanagment/core/utils/extension.dart';
import 'package:jobmanagment/core/widgets/hero_panel.dart';
import 'package:jobmanagment/core/widgets/paged_list.dart';
import 'package:jobmanagment/features/applications/domain/entities/job_application.dart';
import 'package:jobmanagment/features/applications/presentation/bloc/application_bloc.dart';
import 'package:jobmanagment/features/applications/presentation/widgets/application_card.dart';
import 'package:jobmanagment/features/notifications/presentation/bloc/notification_bloc.dart';
import 'package:material_ui/material_ui.dart';

class MyApplicationsPage extends StatelessWidget {
  const MyApplicationsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    return Scaffold(
      appBar: heroAppBar(context, title: l.myApplications, large: true),
      body: BlocBuilder<ApplicationBloc, ApplicationState>(
        builder: (context, state) => PagedList<JobApplication>(
          status: state.status,
          items: state.items,
          failure: state.failure,
          hasMore: state.hasMore,
          loadingMore: state.loadingMore,
          emptyMessage: l.noApplications,
          emptyIcon: Icons.assignment_outlined,
          onRefresh: () {
            final uid = state.uid;
            if (uid == null) return;
            context.read<ApplicationBloc>().add(ApplicationEvent.loadRequested(uid));
            // An interview may have been scheduled, moved or cancelled.
            context.read<NotificationBloc>().add(const NotificationEvent.syncRequested());
          },
          onLoadMore: () => context.read<ApplicationBloc>().add(const ApplicationEvent.nextPageRequested()),
          itemBuilder: (context, a) =>
              ApplicationCard(application: a, onTap: () => context.push(AppRoutes.application(a.id))),
        ),
      ),
    );
  }
}
