import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '/core/theme/app_theme.dart';
import '/providers/health_data_provider.dart';
import '/widgets/analysis/analysis_image.dart';
import '/widgets/analysis/detection_results.dart';
import '/widgets/analysis/personalized_recommendations.dart';

class AnalysisResultScreen extends StatelessWidget {
  final String imagePath;
  final Map<String, dynamic> analysisResults;

  const AnalysisResultScreen({
    super.key,
    required this.imagePath,
    required this.analysisResults,
  });

  double _getScore(String key) {
    final value = analysisResults[key]?['confidence'];
    if (value is num) {
      return value.toDouble();
    }
    return 0.0;
  }

  @override
  Widget build(BuildContext context) {
    final double cariesScore = _getScore('caries');
    final double plaqueScore = _getScore('plaque');
    final double gumScore = _getScore('gum');

    final double overallScore =
        100 - ((cariesScore + plaqueScore + gumScore) / 3);

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Analysis Complete',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// Overall Score
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(32),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [
                    AppTheme.primaryColor,
                    AppTheme.primaryLight,
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(24),
              ),
              child: Column(
                children: [
                  Text(
                    '${overallScore.toInt()}',
                    style: const TextStyle(
                      fontSize: 48,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  Text(
                    'Overall Health Score',
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.white.withValues(alpha: 0.9),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 32),

            /// Analyzed Image
            AnalysisImage(
              imagePath: imagePath,
              detections: analysisResults['detections'] ?? [],
            ),

            const SizedBox(height: 32),

            /// Detection Results
            DetectionResults(
              cariesScore: cariesScore,
              plaqueScore: plaqueScore,
              gumScore: gumScore,
            ),

            const SizedBox(height: 32),

            /// Recommendations
            PersonalizedRecommendations(
              cariesScore: cariesScore,
              plaqueScore: plaqueScore,
              gumScore: gumScore,
            ),

            const SizedBox(height: 24),

            /// Save Button
            SizedBox(
              width: double.infinity,
              height: 56,
              child: ElevatedButton.icon(
                icon: const Icon(Icons.save),
                label: const Text('Save to Health History'),
                onPressed: () {
                  Provider.of<HealthDataService>(
                    context,
                    listen: false,
                  ).saveScan(
                    imagePath: imagePath,
                    cariesScore: cariesScore,
                    plaqueScore: plaqueScore,
                    gumScore: gumScore,
                    overallScore: overallScore,
                  );

                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Scan saved to history!'),
                    ),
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