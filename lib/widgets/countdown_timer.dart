import 'dart:async';
import 'package:flutter/material.dart';
import '../utils/colors.dart';
import '../utils/helper.dart';

class CountdownTimer extends StatefulWidget {
  final DateTime expiryTime;

  const CountdownTimer({super.key, required this.expiryTime});

  @override
  State<CountdownTimer> createState() => _CountdownTimerState();
}

class _CountdownTimerState extends State<CountdownTimer> {
  late Timer _timer;
  Duration _remaining = Duration.zero;

  @override
  void initState() {
    super.initState();
    _updateRemaining();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      _updateRemaining();
    });
  }

  void _updateRemaining() {
    final now = DateTime.now();
    final diff = widget.expiryTime.difference(now);
    if (diff.isNegative) {
      _timer.cancel();
      setState(() {
        _remaining = Duration.zero;
      });
    } else {
      setState(() {
        _remaining = diff;
      });
    }
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final timeStr = AppHelper.formatDuration(_remaining);
    final isExpired = _remaining == Duration.zero;
    final isUrgent = _remaining.inMinutes < 30;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: isExpired
            ? AppColors.errorRed.withValues(alpha: 0.1)
            : isUrgent
                ? AppColors.warningOrange.withValues(alpha: 0.1)
                : AppColors.successGreen.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: isExpired
              ? AppColors.errorRed
              : isUrgent
                  ? AppColors.warningOrange
                  : AppColors.successGreen,
          width: 1.5,
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            isExpired ? Icons.timer_off : Icons.timer,
            color: isExpired
                ? AppColors.errorRed
                : isUrgent
                    ? AppColors.warningOrange
                    : AppColors.successGreen,
            size: 20,
          ),
          const SizedBox(width: 8),
          Text(
            isExpired ? 'EXPIRED' : 'Valid for: $timeStr',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: isExpired
                  ? AppColors.errorRed
                  : isUrgent
                      ? AppColors.warningOrange
                      : AppColors.successGreen,
              letterSpacing: isExpired ? 1.5 : 0.5,
            ),
          ),
        ],
      ),
    );
  }
}
