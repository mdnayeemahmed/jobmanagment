import 'package:flutter_test/flutter_test.dart';
import 'package:jobmanagment/core/errors/failures.dart';
import 'package:jobmanagment/core/utils/view_status.dart';
import 'package:jobmanagment/core/widgets/paged_list.dart';
import 'package:material_ui/material_ui.dart';

import '../helpers.dart';

void main() {
  Widget list(
    ViewStatus status, {
    List<String> items = const [],
    Failure? failure,
    bool hasMore = false,
    VoidCallback? onRefresh,
    VoidCallback? onLoadMore,
  }) => wrap(
    Scaffold(
      body: PagedList<String>(
        status: status,
        items: items,
        failure: failure,
        hasMore: hasMore,
        emptyMessage: 'Nothing here',
        onRefresh: onRefresh ?? () {},
        onLoadMore: onLoadMore,
        itemBuilder: (_, item) => SizedBox(height: 100, child: Text(item)),
      ),
    ),
  );

  testWidgets('shows progress on the first load', (tester) async {
    await tester.pumpWidget(list(ViewStatus.loading));
    expect(find.byType(CircularProgressIndicator), findsOneWidget);
  });

  testWidgets('keeps the rows visible while refreshing', (tester) async {
    await tester.pumpWidget(list(ViewStatus.loading, items: ['a']));
    expect(find.text('a'), findsOneWidget);
    expect(find.byType(CircularProgressIndicator), findsNothing);
  });

  testWidgets('shows the empty message', (tester) async {
    await tester.pumpWidget(list(ViewStatus.empty));
    expect(find.text('Nothing here'), findsOneWidget);
  });

  testWidgets('explains an error and retries', (tester) async {
    var retries = 0;
    await tester.pumpWidget(
      list(ViewStatus.failure, failure: const NetworkFailure(), onRefresh: () => retries++),
    );
    expect(find.textContaining('No connection'), findsOneWidget);
    await tester.tap(find.text('Try again'));
    expect(retries, 1);
  });

  testWidgets('asks for more rows near the end', (tester) async {
    var requests = 0;
    await tester.pumpWidget(
      list(
        ViewStatus.success,
        items: List.generate(20, (i) => 'row $i'),
        hasMore: true,
        onLoadMore: () => requests++,
      ),
    );
    expect(requests, 0);
    await tester.drag(find.byType(ListView), const Offset(0, -2500));
    await tester.pump();
    expect(requests, greaterThan(0));
  });
}
