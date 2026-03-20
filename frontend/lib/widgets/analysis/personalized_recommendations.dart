import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class PersonalizedRecommendations extends StatelessWidget {
  final double cariesScore;
  final double plaqueScore;
  final double gumScore;

  const PersonalizedRecommendations({
    Key? key,
    required this.cariesScore,
    required this.plaqueScore,
    required this.gumScore,
  }) : super(key: key);

  List<String> _getRecommendations() {
    List<String> recs = [];
    
    if (cariesScore > 0.5) {
      recs.add('⚠️ Schedule dentist appointment for potential cavities');
    }
    if (plaqueScore > 0.4) {
      recs.add('🪥 Improve brushing technique - try electric toothbrush');
    }
    if (gumScore > 0.3) {
      recs.add('🧵 Floss daily and use antibacterial mouthwash');
    }
    if (cariesScore < 0.2 && plaqueScore < 0.2 && gumScore < 0.2) {
      recs.add('✅ Excellent! Keep up your great oral hygiene routine');
    }
    
    recs.add('💡 Drink water after meals and avoid sugary drinks');
    
    return recs;
  }

  @override
  Widget build(BuildContext context) {
    final recommendations = _getRecommendations();
    
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(Icons.lightbulb_outline, color: AppTheme.primaryColor),
            SizedBox(width: 12),
            Text(
              'Personalized Recommendations',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
          ],
        ),
        SizedBox(height: 20),
        ...recommendations.map((rec) => Padding(
          padding: EdgeInsets.only(bottom: 12),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: AppTheme.primaryColor.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(Icons.check_circle, size: 20, color: AppTheme.primaryColor),
              ),
              SizedBox(width: 12),
              Expanded(child: Text(rec, style: TextStyle(height: 1.4))),
            ],
          ),
        )),
      ],
    );
  }
}