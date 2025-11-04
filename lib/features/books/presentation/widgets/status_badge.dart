import 'package:flutter/material.dart';
import '../../domain/entities/book.dart';

class StatusBadge extends StatelessWidget {
  final BookStatus status;

  const StatusBadge({
    super.key,
    required this.status,
  });

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    
    Color backgroundColor;
    Color foregroundColor;
    String label;

    switch (status) {
      case BookStatus.toRead:
        backgroundColor = colors.tertiaryContainer;
        foregroundColor = colors.onTertiaryContainer;
        label = 'Por leer';
        break;
      case BookStatus.reading:
        backgroundColor = colors.primaryContainer;
        foregroundColor = colors.onPrimaryContainer;
        label = 'Leyendo';
        break;
      case BookStatus.completed:
        backgroundColor = colors.primary;
        foregroundColor = colors.onPrimary;
        label = 'Completado';
        break;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: foregroundColor,
          fontSize: 12,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}