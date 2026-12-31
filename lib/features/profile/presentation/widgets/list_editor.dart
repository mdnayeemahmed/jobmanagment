import 'package:jobmanagment/core/utils/extension.dart';
import 'package:material_ui/material_ui.dart';

/// Edits a short list of texts, such as skills, one entry at a time.
class ListEditor extends StatefulWidget {
  const ListEditor({super.key, required this.label, this.hint, required this.items, required this.onChanged});
  final String label;
  final String? hint;
  final List<String> items;
  final ValueChanged<List<String>> onChanged;

  static const maxItems = 50;

  @override
  State<ListEditor> createState() => _ListEditorState();
}

class _ListEditorState extends State<ListEditor> {
  final _input = TextEditingController();

  @override
  void dispose() {
    _input.dispose();
    super.dispose();
  }

  void _add() {
    final text = _input.text.trim();
    if (text.isEmpty) return;
    if (!widget.items.contains(text) && widget.items.length < ListEditor.maxItems) {
      widget.onChanged([...widget.items, text]);
    }
    _input.clear();
  }

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(bottom: 16),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TextField(
          controller: _input,
          maxLength: 200,
          onSubmitted: (_) => _add(),
          // Text typed but not yet added must not be lost when the user taps Save.
          onTapOutside: (_) {
            _add();
            FocusManager.instance.primaryFocus?.unfocus();
          },
          decoration: InputDecoration(
            labelText: widget.label,
            hintText: widget.hint,
            counterText: '',
            suffixIcon: IconButton(tooltip: context.l10n.add, onPressed: _add, icon: const Icon(Icons.add)),
          ),
        ),
        Wrap(
          spacing: 8,
          children: [
            for (final item in widget.items)
              InputChip(
                label: Text(item),
                onDeleted: () => widget.onChanged(widget.items.where((i) => i != item).toList()),
              ),
          ],
        ),
      ],
    ),
  );
}
