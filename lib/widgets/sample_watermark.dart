import 'package:flutter/material.dart';
import '../utils/colors.dart';
import '../utils/constants.dart';

class SampleWatermark extends StatelessWidget {
  const SampleWatermark({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            AppColors.errorRed.withValues(alpha: 0.9),
            AppColors.errorRed.withValues(alpha: 0.8),
          ],
        ),
        borderRadius: BorderRadius.circular(8),
      ),
      child: const Text(
        AppConstants.sampleDisclaimer,
        textAlign: TextAlign.center,
        style: TextStyle(
          color: Colors.white,
          fontSize: 14,
          fontWeight: FontWeight.bold,
          letterSpacing: 1.5,
        ),
      ),
    );
  }
}
