import 'package:flutter/foundation.dart';
import 'package:hive/hive.dart';
import '../models/health_scan.dart';

class ScanHistoryService extends ChangeNotifier {
  List<HealthScan> _scans = [];

  List<HealthScan> get scans => List.unmodifiable(_scans);

  ScanHistoryService() {
    _loadScans();
  }

  Future<void> _loadScans() async {
    final box = Hive.box('scanHistory');
    _scans = [];

    for (int i = 0; i < box.length; i++) {
      // Gunakan tanda tanya untuk casting yang aman
      final scan = box.getAt(i) as HealthScan?;
      if (scan != null) {
        _scans.add(scan);
      }
    }

    _scans.sort((a, b) => b.scanDate.compareTo(a.scanDate));
    notifyListeners();
  }

  Future<void> addScan(HealthScan scan) async {
    final box = Hive.box('scanHistory');
    await box.add(scan);
    await _loadScans();
  }

  Future<void> deleteScan(String scanId) async {
    final box = Hive.box('scanHistory');
    final key = _scans.indexWhere((scan) => scan.id == scanId);
    if (key != -1) {
      await box.deleteAt(key);
      await _loadScans();
    }
  }
}
