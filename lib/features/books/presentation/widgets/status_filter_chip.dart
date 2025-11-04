import 'package:flutter/material.dart';
import '../../domain/entities/book.dart';

class StatusFilterChip extends StatelessWidget {
  final String label;
  final BookStatus status;
  final int count;
  final bool isSelected;
  final VoidCallback onSelected;

  const StatusFilterChip({
    super.key,
    required this.label,
    required this.status,
    required this.count,
    required this.isSelected,
    required this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return FilterChip(
      label: Text('$label ($count)'),
      selected: isSelected,
      onSelected: (_) => onSelected(),
      showCheckmark: false,
      backgroundColor: colors.surface,
      selectedColor: colors.primaryContainer,
      labelStyle: TextStyle(
        color: isSelected ? colors.onPrimaryContainer : colors.onSurface,
        fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
      ),
      side: BorderSide(
        color: isSelected ? colors.primary : colors.outline,
        width: isSelected ? 2 : 1,
      ),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),
    );
  }
}