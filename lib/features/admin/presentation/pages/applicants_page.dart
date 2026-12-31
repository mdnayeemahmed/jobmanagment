import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:jobmanagment/core/routes/app_routes.dart';
import 'package:jobmanagment/core/utils/extension.dart';
import 'package:jobmanagment/core/utils/labels.dart';
import 'package:jobmanagment/core/widgets/hero_panel.dart';
import 'package:jobmanagment/core/widgets/paged_list.dart';
import 'package:jobmanagment/features/admin/presentation/bloc/admin_bloc.dart';
import 'package:jobmanagment/features/admin/presentation/widgets/filter_bar.dart';
import 'package:jobmanagment/features/applications/domain/entities/job_application.dart';
import 'package:jobmanagment/features/applications/presentation/widgets/application_card.dart';
import 'package:jobmanagment/features/authentication/presentation/bloc/auth_bloc.dart';
import 'package:material_ui/material_ui.dart';

/// Applicants of one job, or of all the admin's jobs when [jobId] is null.
class ApplicantsPage extends StatefulWidget {
  const ApplicantsPage({super.key, this.jobId});
  final String? jobId;

  @override
  State<ApplicantsPage> createState() => _ApplicantsPageState();
}

class _ApplicantsPageState extends State<ApplicantsPage> {
  late final AdminBloc _bloc = context.read<AdminBloc>();

  @override
  void initState() {
    super.initState();
    _load(null);
  }

  void _load(ApplicationStatus? status) {
    final uid = context.read<AuthBloc>().state.user?.uid;
    if (uid == null) return;
    _bloc.add(AdminEvent.applicantsRequested(uid, jobId: widget.jobId, status: status));
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    return Scaffold(
      appBar: heroAppBar(context, title: l.navApplicants, large: true),
      body: BlocBuilder<AdminBloc, AdminState>(
        builder: (context, state) => Column(
          children: [
            FilterBar<ApplicationStatus>(
              values: ApplicationStatus.values,
              selected: state.statusFilter,
              label: (s) => s.label(l),
              onSelected: _load,
            ),
            Expanded(
              child: PagedList<JobApplication>(
                status: state.status,
                items: state.applicants,
                failure: state.failure,
                hasMore: state.hasMore,
                loadingMore: state.loadingMore,
                emptyMessage: l.noApplicants,
                emptyIcon: Icons.people_outline,
                onRefresh: () => _load(state.statusFilter),
                onLoadMore: () => _bloc.add(const AdminEvent.nextApplicantsRequested()),
                itemBuilder: (context, application) => ApplicationCard(
                  application: application,
                  forAdmin: true,
                  onTap: () async {
                    await context.push(AppRoutes.applicant(application.id));
                    if (mounted) _load(_bloc.state.statusFilter);
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
