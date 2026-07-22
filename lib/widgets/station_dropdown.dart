import 'package:flutter/material.dart';
import '../models/station.dart';
import '../utils/colors.dart';

class StationDropdown extends StatelessWidget {
  final String label;
  final List<Station> stations;
  final Station? selectedStation;
  final ValueChanged<Station?> onChanged;

  const StationDropdown({
    super.key,
    required this.label,
    required this.stations,
    this.selectedStation,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: Theme.of(context).brightness == Brightness.dark
                ? Colors.white70
                : Colors.grey[700],
          ),
        ),
        const SizedBox(height: 8),
        Container(
          decoration: BoxDecoration(
            color: Theme.of(context).cardColor,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: selectedStation != null
                  ? AppColors.primaryBlue
                  : Colors.grey[300]!,
              width: selectedStation != null ? 2 : 1,
            ),
            boxShadow: [
              BoxShadow(
                color: AppColors.cardShadow,
                blurRadius: 8,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: DropdownButtonHideUnderline(
            child: DropdownButton<Station>(
              isExpanded: true,
              value: selectedStation,
              hint: Text(
                'Select $label',
                style: TextStyle(color: Colors.grey[400]),
              ),
              icon: const Icon(Icons.keyboard_arrow_down, color: AppColors.primaryBlue),
              items: stations.map((station) {
                return DropdownMenuItem<Station>(
                  value: station,
                  child: Text(
                    station.name,
                    style: const TextStyle(fontSize: 15),
                  ),
                );
              }).toList(),
              onChanged: onChanged,
            ),
          ),
        ),
      ],
    );
  }
}
