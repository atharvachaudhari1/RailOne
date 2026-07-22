import 'package:flutter/material.dart';
import '../utils/colors.dart';

class ClassSelector extends StatelessWidget {
  final String selectedClass;
  final ValueChanged<String> onChanged;

  const ClassSelector({
    super.key,
    required this.selectedClass,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Travel Class',
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: Theme.of(context).brightness == Brightness.dark
                ? Colors.white70
                : Colors.grey[700],
          ),
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            _buildClassCard(context, 'Second Class', 'second', Icons.airline_seat_recline_normal),
            const SizedBox(width: 12),
            _buildClassCard(context, 'First Class', 'first', Icons.airline_seat_recline_extra),
            const SizedBox(width: 12),
            _buildClassCard(context, 'AC', 'ac', Icons.ac_unit),
          ],
        ),
      ],
    );
  }

  Widget _buildClassCard(
    BuildContext context,
    String label,
    String value,
    IconData icon,
  ) {
    final isSelected = selectedClass == value;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Expanded(
      child: GestureDetector(
        onTap: () => onChanged(value),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 8),
          decoration: BoxDecoration(
            color: isSelected
                ? AppColors.primaryBlue.withValues(alpha: 0.1)
                : Theme.of(context).cardColor,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: isSelected ? AppColors.primaryBlue : Colors.grey[300]!,
              width: isSelected ? 2 : 1,
            ),
            boxShadow: isSelected
                ? [
                    BoxShadow(
                      color: AppColors.primaryBlue.withValues(alpha: 0.2),
                      blurRadius: 8,
                      offset: const Offset(0, 2),
                    ),
                  ]
                : [],
          ),
          child: Column(
            children: [
              Icon(
                icon,
                color: isSelected ? AppColors.primaryBlue : Colors.grey,
                size: 28,
              ),
              const SizedBox(height: 8),
              Text(
                label,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
                  color: isSelected
                      ? AppColors.primaryBlue
                      : isDark
                          ? Colors.white70
                          : Colors.grey[600],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
