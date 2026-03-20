import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class LatestScanCard extends StatelessWidget {
  final dynamic scan; // HealthScan?

  const LatestScanCard({Key? key, this.scan}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: AppTheme.cardColor,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(color: Colors.black08, blurRadius: 12, offset: Offset(0, 4)),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.schedule, color: AppTheme.textSecondary),
              SizedBox(width: 8),
              Text(
                scan != null ? 'Latest Scan' : 'No scans yet',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
              ),
            ],
          ),
          SizedBox(height: 20),
          if (scan != null) ...[
            Row(
              children: [
                Expanded(
                  child: Container(
                    padding: EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: AppTheme.primaryColor.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Column(
                      children: [
                        Text('${scan.overallScore.toInt()}', style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold)),
                        Text('Score', style: TextStyle(fontSize: 14, color: AppTheme.textSecondary)),
                      ],
                    ),
                  ),
                ),
                SizedBox(width: 16),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildMetric('Cavities', 0.2, AppTheme.successColor),
                    _buildMetric('Plaque', 0.1, AppTheme.successColor),
                    _buildMetric('Gums', 0.05, AppTheme.successColor),
                  ],
                ),
              ],
            ),
          ] else ...[
            Center(
              child: Column(
                children: [
                  Icon(Icons.camera_alt, size: 48, color: AppTheme.textSecondary),
                  SizedBox(height: 12),
                  Text('Scan your teeth to get started', style: TextStyle(color: AppTheme.textSecondary)),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildMetric(String label, double value, Color color) {
    return Padding(
      padding: EdgeInsets.only(bottom: 8),
      child: Row(
        children: [
          Container(
            width: 12,
            height: 12,
            decoration: BoxDecoration(color: color, shape: BoxShape.circle),
          ),
          SizedBox(width: 8),
          Text(label, style: TextStyle(fontWeight: FontWeight.w500)),
          Spacer(),
          Text('${(value * 100).toInt()}%', style: TextStyle(color: color)),
        ],
      ),
    );
  }
}