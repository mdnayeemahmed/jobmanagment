import 'package:jobmanagment/core/utils/extension.dart';
import 'package:material_ui/material_ui.dart';

/// A row of chips that picks one value, or all.
class FilterBar<T> extends StatelessWidget {
  const FilterBar({
    super.key,
    required this.values,
    required this.selected,
    required this.label,
    required this.onSelected,
  });
  final List<T> values;
  final T? selected;
  final String Function(T) label;
  final ValueChanged<T?> onSelected;

  @override
  Widget build(BuildContext context) => SizedBox(
    height: 68,
    child: ListView(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.fromLTRB(16, 14, 8, 6),
      children: [
        for (final value in [null, ...values])
          Padding(
            padding: const EdgeInsets.only(right: 8),
            child: ChoiceChip(
              label: Text(value == null ? context.l10n.all : label(value)),
              selected: value == selected,
              onSelected: (_) => onSelected(value),
            ),
          ),
      ],
    ),
  );
}
