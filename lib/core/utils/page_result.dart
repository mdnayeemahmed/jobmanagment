import 'package:equatable/equatable.dart';

/// One page of a list. [cursor] is opaque: only the data source that made it
/// knows what it holds; callers hand it back to get the next page.
class PageResult<T> extends Equatable {
  const PageResult({required this.items, this.cursor, this.hasMore = false});

  final List<T> items;
  final Object? cursor;
  final bool hasMore;

  @override
  List<Object?> get props => [items, cursor, hasMore];
}
