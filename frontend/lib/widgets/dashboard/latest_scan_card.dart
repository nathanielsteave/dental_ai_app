import 'package:flutter/material.dart';

// Gunakan absolute package import agar tidak pernah lagi tersesat dengan '../' atau '/'
import 'package:dental_ai/core/theme/app_theme.dart';
import 'package:dental_ai/models/health_scan.dart';

class LatestScanCard extends StatelessWidget {
  // Ganti 'dynamic' menjadi tipe data yang sebenarnya agar aman dari runtime error
  final HealthScan? scan;

  const LatestScanCard({super.key, this.scan});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: AppTheme.cardColor,
        borderRadius: BorderRadius.circular(20),
        // Perbaikan BoxShadow: Array [] membungkus objek BoxShadow
        boxShadow: const [
          BoxShadow(
            color: Colors.black12, // Menggunakan warna standar karena Colors.black08 tidak ada secara default
            blurRadius: 12, 
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.schedule, color: AppTheme.textSecondary),
              const SizedBox(width: 8),
              Text(
                scan != null ? 'Latest Scan' : 'No scans yet',
                style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
              ),
            ],
          ),
          const SizedBox(height: 20),
          if (scan != null) ...[
            Row(
              children: [
                Expanded(
                  child: Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: AppTheme.primaryColor.withValues(alpha: 0.1), // Menggunakan withValues menggantikan withOpacity yang deprecated
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Column(
                      children: [
                        Text(
                          '${scan!.overallScore.toInt()}', // Menggunakan ! karena kita sudah mengecek scan != null di atas
                          style: const TextStyle(fontSize: 32, fontWeight: FontWeight.bold)
                        ),
                        const Text('Score', style: TextStyle(fontSize: 14, color: AppTheme.textSecondary)),
                      ],
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildMetric('Cavities', scan!.cariesScore, AppTheme.successColor),
                    _buildMetric('Plaque', scan!.plaqueScore, AppTheme.successColor),
                    _buildMetric('Gums', scan!.gumScore, AppTheme.successColor),
                  ],
                ),
              ],
            ),
          ] else ...[
            const Center(
              child: Column(
                children: [
                  Icon(Icons.camera_alt, size: 48, color: AppTheme.textSecondary),
                  SizedBox(height: 12),
                  Text('Scan your teeth to get started', style: TextStyle(color: AppTheme.textSecondary)),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildMetric(String label, double value, Color color) {
    // Tambahkan validasi warna dinamis berdasarkan nilai.
    // Jika skor lebih dari ambang batas (misal 0.5), ubah warna menjadi peringatan/bahaya.
    Color metricColor = value > 0.5 ? AppTheme.dangerColor : color;

    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        children: [
          Container(
            width: 12,
            height: 12,
            decoration: BoxDecoration(color: metricColor, shape: BoxShape.circle),
          ),
          const SizedBox(width: 8),
          Text(label, style: const TextStyle(fontWeight: FontWeight.w500)),
          const Spacer(),
          Text('${(value * 100).toInt()}%', style: TextStyle(color: metricColor)),
        ],
      ),
    );
  }
}