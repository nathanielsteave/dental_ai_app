import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '/models/health_scan.dart';
import '/core/theme/app_theme.dart';

extension RiskLevelColor on String {
  String getRiskColor() {
    switch (this) {
      case 'High':
        return '0xFFEF4444'; // Red
      case 'Medium':
        return '0xFFF97316'; // Orange
      case 'Low':
        return '0xFF22C55E'; // Green
      default:
        return '0xFF6B7280'; // Gray
    }
  }
}

class ScanCard extends StatelessWidget {
  final HealthScan scan;

  const ScanCard({super.key, required this.scan});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppTheme.cardColor,
        borderRadius: BorderRadius.circular(20),
        boxShadow: const [
          BoxShadow(color: Colors.black12, blurRadius: 12, offset: Offset(0, 4)),
        ],
      ),
      child: Row(
        children: [
          // Thumbnail (placeholder)
          Container(
            width: 80,
            height: 80,
            decoration: BoxDecoration(
              color: AppTheme.primaryColor.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(16),
            ),
            child: const Icon(Icons.image, size: 32, color: AppTheme.primaryColor),
          ),
          const SizedBox(width: 16),
          
          // Content
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                      decoration: BoxDecoration(
                        color: Color(int.parse(scan.riskLevel.getRiskColor())),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        scan.riskLevel,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Text(
                      '${scan.overallScore.toInt()}',
                      style: const TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: AppTheme.textPrimary,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                  DateFormat('MMM dd, yyyy • hh:mm a').format(scan.scanDate),
                  style: const TextStyle(
                    color: AppTheme.textSecondary,
                    fontSize: 14,
                  ),
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    _buildMetric('Cavities', scan.cariesScore, AppTheme.dangerColor),
                    const SizedBox(width: 16),
                    _buildMetric('Plaque', scan.plaqueScore, AppTheme.warningColor),
                    const SizedBox(width: 16),
                    _buildMetric('Gums', scan.gumScore, AppTheme.primaryColor),
                  ],
                ),
              ],
            ),
          ),
          
          // Action buttons
          PopupMenuButton<String>(
            icon: const Icon(Icons.more_vert),
            onSelected: (value) {
              // Handle actions: delete, share, etc.
            },
            itemBuilder: (context) => [
              const PopupMenuItem(value: 'delete', child: Text('Delete')),
              const PopupMenuItem(value: 'share', child: Text('Share')),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildMetric(String label, double score, Color color) {
    return Column(
      children: [
        Text(
          '${(score * 100).toInt()}',
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.bold,
            color: color,
          ),
        ),
        Text(label, style: const TextStyle(fontSize: 12, color: AppTheme.textSecondary)),
      ],
    );
  }
}