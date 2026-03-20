import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'package:provider/provider.dart';
import '../models/health_scan.dart';
import '../services/scan_history_service.dart';
import '../theme/app_theme.dart';
import '../widgets/scan_card.dart';

class HealthHistoryScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Health History', style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: Consumer<ScanHistoryService>(
        builder: (context, historyService, child) {
          if (historyService.scans.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.history, size: 80, color: AppTheme.textSecondary),
                  SizedBox(height: 24),
                  Text(
                    'No scans yet',
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: AppTheme.textPrimary),
                  ),
                  SizedBox(height: 12),
                  Text(
                    'Your scan history will appear here',
                    style: TextStyle(color: AppTheme.textSecondary),
                  ),
                ],
              ),
            );
          }

          return Column(
            children: [
              Padding(
                padding: EdgeInsets.all(24),
                child: Row(
                  children: [
                    Text(
                      '${historyService.scans.length} Scans',
                      style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
                    ),
                    Spacer(),
                    TextButton.icon(
                      onPressed: () {},
                      icon: Icon(Icons.trending_up),
                      label: Text('Trends'),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: ListView.builder(
                  padding: EdgeInsets.symmetric(horizontal: 24),
                  itemCount: historyService.scans.length,
                  itemBuilder: (context, index) {
                    final scan = historyService.scans[index];
                    return Padding(
                      padding: EdgeInsets.only(bottom: 16),
                      child: ScanCard(scan: scan),
                    );
                  },
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}