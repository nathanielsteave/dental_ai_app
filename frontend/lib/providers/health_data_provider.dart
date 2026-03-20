import 'package:flutter/foundation.dart';
import 'package:hive/hive.dart';
import '../models/health_scan.dart';

class HealthDataService extends ChangeNotifier {
  double _overallScore = 85.0;
  String _riskLevel = 'Low';
  HealthScan? _latestScan;
  final String _dailyTip = 'Floss before brushing for better results!';

  double get overallScore => _overallScore;
  String get riskLevel => _riskLevel;
  HealthScan? get latestScan => _latestScan;
  String get dailyTip => _dailyTip;

  HealthDataService() {
    _loadData();
  }

  Future<void> _loadData() async {
    final box = Hive.box('healthData');
    _overallScore = box.get('overallScore', defaultValue: 85.0);
    _riskLevel = box.get('riskLevel', defaultValue: 'Low');
    notifyListeners();
  }

  Future<void> saveScan({
    required String imagePath,
    required double cariesScore,
    required double plaqueScore,
    required double gumScore,
    required double overallScore,
  }) async {
    final scanBox = Hive.box('scanHistory');
    final scan = HealthScan(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      scanDate: DateTime.now(),
      cariesScore: cariesScore,
      plaqueScore: plaqueScore,
      gumScore: gumScore,
      overallScore: overallScore,
      riskLevel: _getRiskLevel(overallScore),
      recommendations: _generateRecommendations(cariesScore, plaqueScore, gumScore),
      imagePath: imagePath,
    );

    await scanBox.add(scan);
    
    _latestScan = scan;
    _overallScore = overallScore;
    _riskLevel = scan.riskLevel;
    notifyListeners();
  }

  String _getRiskLevel(double score) {
    if (score >= 80) return 'Low';
    if (score >= 60) return 'Medium';
    return 'High';
  }

  Map<String, double> _generateRecommendations(double caries, double plaque, double gum) {
    return {
      'brushing_needed': plaque > 0.4 ? 1.0 : 0.0,
      'flossing_needed': (plaque + gum) > 0.6 ? 1.0 : 0.0,
      'dentist_visit': caries > 0.5 ? 1.0 : 0.0,
    };
  }
}