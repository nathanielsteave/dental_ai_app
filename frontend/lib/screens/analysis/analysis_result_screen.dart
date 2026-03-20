import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../theme/app_theme.dart';
import '../services/health_data_service.dart';
import '../widgets/analysis_image.dart';
import '../widgets/detection_results.dart';
import '../widgets/personalized_recommendations.dart';

class AnalysisResultScreen extends StatelessWidget {
  final String imagePath;
  final Map<String, dynamic> analysisResults;

  const AnalysisResultScreen({
    Key? key,
    required this.imagePath,
    required this.analysisResults,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final cariesScore = analysisResults['caries']?['confidence'] ?? 0.0;
    final plaqueScore = analysisResults['plaque']?['confidence'] ?? 0.0;
    final gumScore = analysisResults['gum']?['confidence'] ?? 0.0;
    final overallScore = 100 - ((cariesScore + plaqueScore + gumScore) / 3);

    return Scaffold(
      appBar: AppBar(
        title: Text('Analysis Complete',
            style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Overall Score
            Container(
              width: double.infinity,
              padding: EdgeInsets.all(32),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [AppTheme.primaryColor, AppTheme.primaryLight],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(24),
              ),
              child: Column(
                children: [
                  Text(
                    '${overallScore.toInt()}',
                    style: TextStyle(
                      fontSize: 48,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  Text(
                    'Overall Health Score',
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.white.withOpacity(0.9),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 32),

            // Analyzed Image with Highlights
            AnalysisImage(
              imagePath: imagePath,
              detections: analysisResults['detections'] ?? [],
            ),
            SizedBox(height: 32),

            // Detection Results
            DetectionResults(
              cariesScore: cariesScore,
              plaqueScore: plaqueScore,
              gumScore: gumScore,
            ),
            SizedBox(height: 32),

            // Recommendations
            PersonalizedRecommendations(
              cariesScore: cariesScore,
              plaqueScore: plaqueScore,
              gumScore: gumScore,
            ),

            SizedBox(height: 24),
            // Save & Share Button
            SizedBox(
              width: double.infinity,
              height: 56,
              child: ElevatedButton.icon(
                icon: Icon(Icons.save),
                label: Text('Save to Health History'),
                onPressed: () {
                  Provider.of<HealthDataService>(context, listen: false)
                      .saveScan(
                    imagePath: imagePath,
                    cariesScore: cariesScore,
                    plaqueScore: plaqueScore,
                    gumScore: gumScore,
                    overallScore: overallScore,
                  );
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('Scan saved to history!')),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
