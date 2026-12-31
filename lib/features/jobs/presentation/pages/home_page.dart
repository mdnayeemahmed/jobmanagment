import 'dart:async';

import 'package:flutter/rendering.dart' show ScrollDirection;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:jobmanagment/core/routes/app_routes.dart';
import 'package:jobmanagment/core/theme/app_colors.dart';
import 'package:jobmanagment/core/utils/extension.dart';
import 'package:jobmanagment/core/widgets/hero_panel.dart';
import 'package:jobmanagment/core/widgets/paged_list.dart';
import 'package:jobmanagment/features/jobs/domain/entities/job.dart';
import 'package:jobmanagment/features/jobs/presentation/bloc/job_bloc.dart';
import 'package:jobmanagment/features/jobs/presentation/widgets/job_card.dart';
import 'package:jobmanagment/features/jobs/presentation/widgets/job_filter_sheet.dart';
import 'package:jobmanagment/features/profile/presentation/bloc/profile_bloc.dart';
import 'package:jobmanagment/features/saved_jobs/presentation/widgets/bookmark_button.dart';
import 'package:material_ui/material_ui.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final _search = TextEditingController();
  Timer? _debounce;
  bool _compact = false;

  @override
  void dispose() {
    _debounce?.cancel();
    _search.dispose();
    super.dispose();
  }

  void _onSearch(String text) {
    _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 400), () {
      final bloc = context.read<JobBloc>();
      if (text.trim() == bloc.state.filter.query) return;
      bloc.add(JobEvent.filterChanged(bloc.state.filter.withQuery(text.trim())));
    });
  }

  Future<void> _openFilters() async {
    final bloc = context.read<JobBloc>();
    final filter = await JobFilterSheet.show(context, bloc.state.filter);
    // The text may have changed while the sheet was open.
    if (filter != null && mounted) {
      bloc.add(JobEvent.filterChanged(filter.withQuery(_search.text.trim())));
    }
  }

  /// The headline makes room for the jobs while scrolling down.
  bool _onScroll(UserScrollNotification n) {
    if (n.metrics.axis != Axis.vertical || n.direction == ScrollDirection.idle) return false;
    final compact = n.direction == ScrollDirection.reverse && n.metrics.maxScrollExtent > 200;
    if (compact != _compact) setState(() => _compact = compact);
    return false;
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    return Scaffold(
      body: BlocBuilder<JobBloc, JobState>(
        builder: (context, state) => Column(
          children: [
            HeroPanel(
              padding: const EdgeInsets.fromLTRB(20, 14, 12, 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  AnimatedSize(
                    duration: MediaQuery.disableAnimationsOf(context)
                        ? Duration.zero
                        : const Duration(milliseconds: 220),
                    curve: Curves.easeOutCubic,
                    alignment: Alignment.bottomLeft,
                    child: _compact ? const SizedBox(width: double.infinity) : const _Greeting(),
                  ),
                  Row(
                    children: [
                      Expanded(child: _searchField(context)),
                      const SizedBox(width: 4),
                      IconButton(
                        onPressed: _openFilters,
                        tooltip: l.filters,
                        color: Colors.white,
                        icon: Badge(
                          isLabelVisible: state.filter.activeCount > 0,
                          backgroundColor: AppColor.lime,
                          textColor: AppColor.ink,
                          label: Text('${state.filter.activeCount}'),
                          child: const Icon(Icons.tune),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            Expanded(
              child: NotificationListener<UserScrollNotification>(
                onNotification: _onScroll,
                child: PagedList<Job>(
                  status: state.status,
                  items: state.jobs,
                  failure: state.failure,
                  hasMore: state.hasMore,
                  loadingMore: state.loadingMore,
                  emptyMessage: l.noJobs,
                  emptyIcon: Icons.search_off,
                  onRefresh: () => context.read<JobBloc>().add(const JobEvent.refreshRequested()),
                  onLoadMore: () => context.read<JobBloc>().add(const JobEvent.nextPageRequested()),
                  itemBuilder: (context, job) => JobCard(
                    job: job,
                    onTap: () => context.push(AppRoutes.job(job.id)),
                    trailing: BookmarkButton(job: job),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _searchField(BuildContext context) {
    final l = context.l10n;
    return ValueListenableBuilder(
      valueListenable: _search,
      builder: (_, value, _) => TextField(
        controller: _search,
        onChanged: _onSearch,
        textInputAction: TextInputAction.search,
        style: TextStyle(color: Theme.of(context).colorScheme.onSurface),
        decoration: InputDecoration(
          hintText: l.searchHint,
          prefixIcon: const Icon(Icons.search),
          suffixIcon: value.text.isEmpty
              ? null
              : IconButton(
                  tooltip: l.clear,
                  icon: const Icon(Icons.close),
                  onPressed: () {
                    _search.clear();
                    _onSearch('');
                  },
                ),
        ),
      ),
    );
  }
}

class _Greeting extends StatelessWidget {
  const _Greeting();

  @override
  Widget build(BuildContext context) {
    final name = context.select((ProfileBloc bloc) => bloc.state.profile?.name.split(' ').first);
    return SizedBox(
      width: double.infinity,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            name == null ? context.l10n.appTitle : context.l10n.hello(name),
            style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600, color: AppColor.lime),
          ),
          const SizedBox(height: 4),
          Text(context.l10n.homeHeadline, style: Theme.of(context).textTheme.headlineMedium),
          const SizedBox(height: 20),
        ],
      ),
    );
  }
}
