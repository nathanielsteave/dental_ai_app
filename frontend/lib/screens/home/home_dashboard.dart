import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../theme/app_theme.dart';
import '../services/health_data_service.dart';
import '../widgets/health_score_card.dart';
import '../widgets/risk_indicator.dart';
import '../widgets/latest_scan_card.dart';
import '../widgets/daily_tip_card.dart';
import 'teeth_scanner_screen.dart';
import 'health_history_screen.dart';
import 'profile_screen.dart';

class HomeDashboard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('DentalAI', style: TextStyle(fontWeight: FontWeight.bold)),
        actions: [
          IconButton(
            icon: Icon(Icons.person),
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => ProfileScreen()),
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(24),
        child: Consumer<HealthDataService>(
          builder: (context, healthService, child) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Health Score Card
                HealthScoreCard(score: healthService.overallScore),
                SizedBox(height: 24),

                // Risk Indicator
                RiskIndicator(riskLevel: healthService.riskLevel),
                SizedBox(height: 24),

                // Action Buttons
                Row(
                  children: [
                    Expanded(
                      child: _buildActionButton(
                        context,
                        icon: Icons.camera_alt,
                        label: 'Scan Teeth',
                        color: AppTheme.primaryColor,
                        onTap: () => Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (_) => TeethScannerScreen()),
                        ),
                      ),
                    ),
                    SizedBox(width: 16),
                    Expanded(
                      child: _buildActionButton(
                        context,
                        icon: Icons.history,
                        label: 'History',
                        color: AppTheme.primaryLight,
                        onTap: () => Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (_) => HealthHistoryScreen()),
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 24),

                // Latest Scan
                LatestScanCard(scan: healthService.latestScan),
                SizedBox(height: 24),

                // Daily Tip
                DailyTipCard(tip: healthService.dailyTip),
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _buildActionButton(
    BuildContext context, {
    required IconData icon,
    required String label,
    required Color color,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.all(20),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [color, color.withOpacity(0.8)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: color.withOpacity(0.3),
              blurRadius: 20,
              offset: Offset(0, 10),
            ),
          ],
        ),
        child: Column(
          children: [
            Icon(icon, size: 32, color: Colors.white),
            SizedBox(height: 8),
            Text(
              label,
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w600,
                fontSize: 14,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
