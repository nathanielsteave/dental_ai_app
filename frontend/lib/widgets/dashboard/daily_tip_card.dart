import 'package:flutter/material.dart';
import 'dart:math';
import '../theme/app_theme.dart';

class DailyTipCard extends StatelessWidget {
  final String tip;

  const DailyTipCard({Key? key, required this.tip}) : super(key: key);

  static final List<String> _tips = [
    'Floss before brushing for better results!',
    'Use fluoride toothpaste twice daily',
    'Drink water after meals to rinse bacteria',
    'Replace toothbrush every 3 months',
    'Electric toothbrushes are 21% more effective',
    'Don\'t rinse immediately after brushing',
    'Chew sugar-free gum after meals',
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(24),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [AppTheme.primaryColor.withOpacity(0.1), Colors.transparent],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppTheme.primaryColor.withOpacity(0.2)),
      ),
      child: Row(
        children: [
          Container(
            padding: EdgeInsets.all(16),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [AppTheme.primaryColor, AppTheme.primaryLight],
              ),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Icon(Icons.lightbulb, color: Colors.white, size: 28),
          ),
          SizedBox(width: 20),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(
                      'Daily Tip',
                      style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                    ),
                    Spacer(),
                    TextButton(
                      onPressed: () {},
                      child: Text('View All'),
                    ),
                  ],
                ),
                SizedBox(height: 12),
                Text(
                  tip,
                  style: TextStyle(
                    fontSize: 16,
                    height: 1.4,
                    color: AppTheme.textPrimary,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}