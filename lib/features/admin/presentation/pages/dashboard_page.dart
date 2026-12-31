import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:jobmanagment/core/errors/failures.dart';
import 'package:jobmanagment/core/routes/app_routes.dart';
import 'package:jobmanagment/core/theme/app_colors.dart';
import 'package:jobmanagment/core/utils/extension.dart';
import 'package:jobmanagment/core/utils/view_status.dart';
import 'package:jobmanagment/core/widgets/hero_panel.dart';
import 'package:jobmanagment/core/widgets/state_views.dart';
import 'package:jobmanagment/features/admin/domain/entities/dashboard_stats.dart';
import 'package:jobmanagment/features/admin/presentation/bloc/admin_bloc.dart';
import 'package:jobmanagment/features/admin/presentation/widgets/pipeline_bar.dart';
import 'package:jobmanagment/features/authentication/presentation/bloc/auth_bloc.dart';
import 'package:material_ui/material_ui.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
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
      body: BlocBuilder<AdminBloc, AdminState>(
        builder: (context, state) {
          final stats = state.stats;
          if (state.dashboardStatus == ViewStatus.failure) {
            return FailureView(failure: state.dashboardFailure ?? const UnknownFailure(), onRetry: _load);
          }
          if (stats == null) return const LoadingView();
          return RefreshIndicator(
            onRefresh: () async => _load(),
            child: ListView(
              padding: EdgeInsets.zero,
              children: [
                _hero(context, stats),
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      IntrinsicHeight(
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          spacing: 10,
                          children: [
                            for (final (label, value) in [
                              (l.openJobs, stats.openJobs),
                              (l.publishedJobs, stats.publishedJobs),
                              (l.shortlisted, stats.shortlisted),
                            ])
                              Expanded(
                                child: _StatCard(label: label, value: value),
                              ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 12),
                      Card(
                        clipBehavior: Clip.antiAlias,
                        child: InkWell(
                          onTap: () => context.push(AppRoutes.reports),
                          child: Padding(
                            padding: const EdgeInsets.all(18),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    Expanded(child: Text(l.pipeline, style: context.heading)),
                                    Tooltip(message: l.reports, child: const Icon(Icons.chevron_right)),
                                  ],
                                ),
                                const SizedBox(height: 14),
                                PipelineBar(stats: stats),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _hero(BuildContext context, DashboardStats stats) {
    final l = context.l10n;
    return HeroPanel(
      padding: const EdgeInsets.fromLTRB(20, 12, 12, 26),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  l.dashboardHeadline,
                  style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600, color: AppColor.lime),
                ),
              ),
              IconButton(
                tooltip: l.refresh,
                color: Colors.white,
                onPressed: _load,
                icon: const Icon(Icons.refresh),
              ),
            ],
          ),
          Text(
            context.number(stats.applications),
            style: Theme.of(context).textTheme.displayMedium?.copyWith(fontSize: 72, color: Colors.white),
          ),
          Text(l.applications, style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w600)),
          const SizedBox(height: 22),
          FilledButton.icon(
            style: FilledButton.styleFrom(backgroundColor: AppColor.lime, foregroundColor: AppColor.ink),
            onPressed: () async {
              await context.push(AppRoutes.jobForm);
              if (mounted) _load();
            },
            icon: const Icon(Icons.add),
            label: Text(l.createJob),
          ),
        ],
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  const _StatCard({required this.label, required this.value});
  final String label;
  final int value;

  @override
  Widget build(BuildContext context) => Card(
    child: Padding(
      padding: const EdgeInsets.fromLTRB(14, 14, 10, 14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(context.number(value), style: Theme.of(context).textTheme.headlineMedium),
          const SizedBox(height: 2),
          Text(label, style: TextStyle(fontSize: 13, height: 1.3, color: context.color.textSecondary)),
        ],
      ),
    ),
  );
}
