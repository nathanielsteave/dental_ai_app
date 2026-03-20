import 'package:flutter/material.dart';
import '/core/theme/app_theme.dart';

class RiskIndicator extends StatelessWidget {
  final String riskLevel;

  const RiskIndicator({super.key, required this.riskLevel});

  Color _getColor() {
    switch (riskLevel) {
      case 'Low':
        return AppTheme.successColor;
      case 'Medium':
        return AppTheme.warningColor;
      case 'High':
        return AppTheme.dangerColor;
      default:
        return Colors.grey;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24),
      width: double.infinity,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [_getColor(), _getColor().withValues(alpha: 0.5)],
        ),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        children: [
          Icon(
            _getIcon(),
            color: Colors.white,
            size: 32,
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Current Risk Level',
                  style: TextStyle(color: Colors.white.withValues(alpha: 0.9)),
                ),
                const SizedBox(height: 4),
                Text(
                  riskLevel,
                  style: const TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.2),
              borderRadius: BorderRadius.circular(20),
            ),
            child: const Text(
              'View Details',
              style: TextStyle(color: Colors.white),
            ),
          ),
        ],
      ),
    );
  }

  IconData _getIcon() {
    switch (riskLevel) {
      case 'Low':
        return Icons.shield_outlined;
      case 'Medium':
        return Icons.warning_amber_outlined;
      case 'High':
        return Icons.warning_outlined;
      default:
        return Icons.help_outline;
    }
  }
}
