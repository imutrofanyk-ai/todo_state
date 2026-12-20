import 'package:material_ui/material_ui.dart';

import '../models/todo_filter.dart';

/// Перемикач «Усі / Активні / Виконані».
class FilterBar extends StatelessWidget {
  const FilterBar({super.key, required this.filter, required this.onChanged});

  final TodoFilter filter;
  final ValueChanged<TodoFilter> onChanged;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: SegmentedButton<TodoFilter>(
        segments: [
          for (final f in TodoFilter.values)
            ButtonSegment<TodoFilter>(value: f, label: Text(f.label)),
        ],
        selected: {filter},
        onSelectionChanged: (selection) => onChanged(selection.first),
      ),
    );
  }
}
