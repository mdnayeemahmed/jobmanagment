import 'package:equatable/equatable.dart';
import 'package:jobmanagment/features/jobs/domain/entities/job.dart';

class JobFilter extends Equatable {
  const JobFilter({this.query = '', this.location = '', this.category, this.type, this.minSalary});

  final String query;
  final String location;
  final JobCategory? category;
  final JobType? type;
  final int? minSalary;

  /// Filters set in the filter sheet, not counting the search text.
  int get activeCount =>
      [location.isNotEmpty, category != null, type != null, minSalary != null].where((a) => a).length;

  JobFilter withQuery(String value) =>
      JobFilter(query: value, location: location, category: category, type: type, minSalary: minSalary);

  @override
  List<Object?> get props => [query, location, category, type, minSalary];
}
