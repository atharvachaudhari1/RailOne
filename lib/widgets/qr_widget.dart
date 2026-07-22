import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:qr_flutter/qr_flutter.dart';
import '../utils/colors.dart';

class QrWidget extends StatelessWidget {
  final String ticketNumber;
  final String from;
  final String to;
  final String travelClass;
  final int fare;
  final String time;

  const QrWidget({
    super.key,
    required this.ticketNumber,
    required this.from,
    required this.to,
    required this.travelClass,
    required this.fare,
    required this.time,
  });

  @override
  Widget build(BuildContext context) {
    final qrData = jsonEncode({
      'sample': true,
      'ticket': ticketNumber,
      'from': from,
      'to': to,
      'class': travelClass,
      'fare': '$fare',
      'time': time,
    });

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey[200]!),
      ),
      child: Column(
        children: [
          QrImageView(
            data: qrData,
            version: QrVersions.auto,
            size: 180,
            backgroundColor: Colors.white,
            eyeStyle: const QrEyeStyle(
              eyeShape: QrEyeShape.square,
              color: AppColors.darkBlue,
            ),
            dataModuleStyle: const QrDataModuleStyle(
              dataModuleShape: QrDataModuleShape.square,
              color: AppColors.darkBlue,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Scan for ticket info',
            style: TextStyle(
              fontSize: 12,
              color: Colors.grey[500],
            ),
          ),
        ],
      ),
    );
  }
}
