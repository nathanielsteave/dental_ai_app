import 'package:flutter/material.dart';
import '/core/theme/app_theme.dart';

class DetectionResults extends StatelessWidget {
  final double cariesScore;
  final double plaqueScore;
  final double gumScore;

  const DetectionResults({
    super.key,
    required this.cariesScore,
    required this.plaqueScore,
    required this.gumScore,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Detection Results',
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 24),
        Row(
          children: [
            Expanded(child: _buildResultCard('Cavities', cariesScore, AppTheme.dangerColor)),
            const SizedBox(width: 16),
            Expanded(child: _buildResultCard('Plaque', plaqueScore, AppTheme.warningColor)),
          ],
        ),
        const SizedBox(height: 16),
        Expanded(child: _buildResultCard('Gum Health', gumScore, AppTheme.primaryColor)),
      ],
    );
  }

  Widget _buildResultCard(String title, double score, Color color) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [color.withValues(alpha: 0.1), Colors.transparent],
        ),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: color.withValues(alpha: 0.2)),
      ),
      child: Column(
        children: [
          Text(
            title,
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 12),
          Stack(
            alignment: Alignment.center,
            children: [
              SizedBox(
                width: 60,
                height: 60,
                child: CircularProgressIndicator(
                  value: score,
                  strokeWidth: 6,
                  backgroundColor: Colors.grey.shade200,
                  valueColor: AlwaysStoppedAnimation<Color>(color),
                ),
              ),
              Text(
                '${(score * 100).toInt()}%',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  color: color,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}