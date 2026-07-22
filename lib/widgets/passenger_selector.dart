import 'package:flutter/material.dart';
import '../utils/colors.dart';

class PassengerSelector extends StatelessWidget {
  final int adults;
  final int children;
  final int seniorCitizens;
  final ValueChanged<int> onAdultsChanged;
  final ValueChanged<int> onChildrenChanged;
  final ValueChanged<int> onSeniorCitizensChanged;

  const PassengerSelector({
    super.key,
    required this.adults,
    required this.children,
    required this.seniorCitizens,
    required this.onAdultsChanged,
    required this.onChildrenChanged,
    required this.onSeniorCitizensChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Passengers',
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: Theme.of(context).brightness == Brightness.dark
                ? Colors.white70
                : Colors.grey[700],
          ),
        ),
        const SizedBox(height: 12),
        _buildPassengerRow(
          context,
          'Adults',
          adults,
          onAdultsChanged,
          Icons.person,
        ),
        const SizedBox(height: 8),
        _buildPassengerRow(
          context,
          'Children',
          children,
          onChildrenChanged,
          Icons.child_care,
        ),
        const SizedBox(height: 8),
        _buildPassengerRow(
          context,
          'Senior Citizens',
          seniorCitizens,
          onSeniorCitizensChanged,
          Icons.elderly,
        ),
      ],
    );
  }

  Widget _buildPassengerRow(
    BuildContext context,
    String label,
    int count,
    ValueChanged<int> onChanged,
    IconData icon,
  ) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: count > 0 ? AppColors.primaryBlue : Colors.grey[300]!,
          width: count > 0 ? 1.5 : 1,
        ),
      ),
      child: Row(
        children: [
          Icon(icon, color: AppColors.primaryBlue, size: 22),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              label,
              style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w500,
                color: isDark ? Colors.white : Colors.grey[800],
              ),
            ),
          ),
          _buildCounterButton(
            context,
            Icons.remove,
            count > 0 ? () => onChanged(count - 1) : null,
            isDark,
          ),
          const SizedBox(width: 16),
          Container(
            width: 40,
            alignment: Alignment.center,
            child: Text(
              '$count',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: count > 0 ? AppColors.primaryBlue : Colors.grey,
              ),
            ),
          ),
          const SizedBox(width: 16),
          _buildCounterButton(
            context,
            Icons.add,
            count < 9 ? () => onChanged(count + 1) : null,
            isDark,
          ),
        ],
      ),
    );
  }

  Widget _buildCounterButton(
    BuildContext context,
    IconData icon,
    VoidCallback? onPressed,
    bool isDark,
  ) {
    return Material(
      color: onPressed != null
          ? AppColors.primaryBlue.withValues(alpha: 0.1)
          : Colors.grey.withValues(alpha: 0.1),
      borderRadius: BorderRadius.circular(8),
      child: InkWell(
        onTap: onPressed,
        borderRadius: BorderRadius.circular(8),
        child: Container(
          width: 36,
          height: 36,
          alignment: Alignment.center,
          child: Icon(
            icon,
            size: 20,
            color: onPressed != null ? AppColors.primaryBlue : Colors.grey,
          ),
        ),
      ),
    );
  }
}
