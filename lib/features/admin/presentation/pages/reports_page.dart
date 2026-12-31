import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:jobmanagment/core/errors/failures.dart';
import 'package:jobmanagment/core/utils/extension.dart';
import 'package:jobmanagment/core/utils/view_status.dart';
import 'package:jobmanagment/core/widgets/hero_panel.dart';
import 'package:jobmanagment/core/widgets/state_views.dart';
import 'package:jobmanagment/features/admin/presentation/bloc/admin_bloc.dart';
import 'package:jobmanagment/features/admin/presentation/widgets/pipeline_bar.dart';
import 'package:jobmanagment/features/authentication/presentation/bloc/auth_bloc.dart';
import 'package:material_ui/material_ui.dart';

/// Applications by status across the admin's jobs.
class ReportsPage extends StatefulWidget {
  const ReportsPage({super.key});

  @override
  State<ReportsPage> createState() => _ReportsPageState();
}

class _ReportsPageState extends State<ReportsPage> {
  @override
  void initState() {
    super.initState();
    _load();
  }

  void _load() {
    final uid = context.read<AuthBloc>().state.user?.uid;
    if (uid != null) context.read<AdminBloc>().add(AdminEvent.dashboardRequested(uid));
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    return Scaffold(
      appBar: heroAppBar(context, title: l.reports, large: true),
      body: BlocBuilder<AdminBloc, AdminState>(
        builder: (context, state) {
          if (state.dashboardStatus == ViewStatus.failure) {
            return FailureView(failure: state.dashboardFailure ?? const UnknownFailure(), onRetry: _load);
          }
          final stats = state.stats;
          if (stats == null) return const LoadingView();
          if (stats.applications == 0) return EmptyView(message: l.noApplicants, icon: Icons.bar_chart);
          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        context.number(stats.applications),
                        style: Theme.of(context).textTheme.displayMedium,
                      ),
                      const SizedBox(height: 4),
                      Text(l.applicationsByStatus, style: TextStyle(color: context.color.textSecondary)),
                      const SizedBox(height: 20),
                      PipelineBar(stats: stats),
                    ],
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
