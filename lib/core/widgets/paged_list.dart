import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:jobmanagment/core/errors/failures.dart';
import 'package:jobmanagment/core/utils/view_status.dart';
import 'package:jobmanagment/core/widgets/state_views.dart';
import 'package:material_ui/material_ui.dart';

/// A list with every state the app needs: first load, empty, error with retry,
/// pull to refresh, and more rows as the user nears the end.
class PagedList<T> extends StatelessWidget {
  const PagedList({
    super.key,
    required this.status,
    required this.items,
    required this.itemBuilder,
    required this.emptyMessage,
    required this.onRefresh,
    this.emptyIcon = Icons.inbox_outlined,
    this.failure,
    this.hasMore = false,
    this.loadingMore = false,
    this.onLoadMore,
  });

  final ViewStatus status;
  final List<T> items;
  final Widget Function(BuildContext, T) itemBuilder;
  final String emptyMessage;
  final IconData emptyIcon;
  final VoidCallback onRefresh;
  final Failure? failure;
  final bool hasMore;
  final bool loadingMore;
  final VoidCallback? onLoadMore;

  @override
  Widget build(BuildContext context) {
    final Widget child;
    if (status == ViewStatus.initial || (status == ViewStatus.loading && items.isEmpty)) {
      child = const LoadingView();
    } else if (status == ViewStatus.failure) {
      child = _scrollable(FailureView(failure: failure ?? const UnknownFailure(), onRetry: onRefresh));
    } else if (items.isEmpty) {
      child = _scrollable(EmptyView(message: emptyMessage, icon: emptyIcon));
    } else {
      child = NotificationListener<ScrollNotification>(
        onNotification: (n) {
          // After a failed page the footer offers a retry instead.
          if (hasMore && !loadingMore && failure == null && n.metrics.extentAfter < 300) {
            onLoadMore?.call();
          }
          return false;
        },
        child: ListView.separated(
          physics: const AlwaysScrollableScrollPhysics(),
          // The space at the end keeps the last row clear of a floating button.
          padding: EdgeInsets.fromLTRB(16.w, 16.h, 16.w, 96.h),
          itemCount: items.length + (hasMore ? 1 : 0),
          separatorBuilder: (_, _) => SizedBox(height: 12.h),
          itemBuilder: (context, i) => i < items.length ? itemBuilder(context, items[i]) : _footer(),
        ),
      );
    }
    return RefreshIndicator(onRefresh: () async => onRefresh(), child: child);
  }

  Widget _footer() {
    if (failure != null) return FailureView(failure: failure!, onRetry: () => onLoadMore?.call());
    // A short page cannot be scrolled, so it needs a button as well.
    return Center(
      child: loadingMore
          ? const Padding(padding: EdgeInsets.all(12), child: CircularProgressIndicator())
          : IconButton(onPressed: onLoadMore, icon: const Icon(Icons.expand_more)),
    );
  }

  /// Keeps pull to refresh working when there is nothing to scroll.
  Widget _scrollable(Widget child) => LayoutBuilder(
    builder: (_, constraints) => SingleChildScrollView(
      physics: const AlwaysScrollableScrollPhysics(),
      child: ConstrainedBox(
        constraints: BoxConstraints(minHeight: constraints.maxHeight),
        child: child,
      ),
    ),
  );
}
