import 'package:hive/hive.dart';

part 'health_scan.g.dart';

@HiveType(typeId: 0)
class HealthScan {
  @HiveField(0)
  final String id;

  @HiveField(1)
  final DateTime scanDate;

  @HiveField(2)
  final double cariesScore;

  @HiveField(3)
  final double plaqueScore;

  @HiveField(4)
  final double gumScore;

  @HiveField(5)
  final double overallScore;

  @HiveField(6)
  final String riskLevel;

  @HiveField(7)
  final Map<String, double> recommendations;

  @HiveField(8)
  final String? imagePath;

  HealthScan({
    required this.id,
    required this.scanDate,
    required this.cariesScore,
    required this.plaqueScore,
    required this.gumScore,
    required this.overallScore,
    required this.riskLevel,
    required this.recommendations,
    this.imagePath,
  });

  String getRiskColor() {
    switch (riskLevel) {
      case 'Low':
        return '#10B981';
      case 'Medium':
        return '#F59E0B';
      case 'High':
        return '#EF4444';
      default:
        return '#64748B';
    }
  }
}
