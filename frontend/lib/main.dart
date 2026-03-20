import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:provider/provider.dart';

// Import dengan path yang BENAR sesuai struktur folder Anda
import 'screens/onboarding/onboarding_screen.dart';
import 'providers/health_data_provider.dart';
import 'providers/scan_history_provider.dart';
import 'core/theme/app_theme.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Initialize Hive
  await Hive.initFlutter();
  await Hive.openBox('healthData');
  await Hive.openBox('scanHistory');
  
  // Set preferred orientations
  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
  ]);
  
  runApp(
    MultiProvider(
      providers: [
        // Panggil nama KELAS yang sebenarnya, bukan nama filenya
        ChangeNotifierProvider(create: (_) => HealthDataService()),
        ChangeNotifierProvider(create: (_) => ScanHistoryService()),
      ],
      child: const DentalAIApp(),
    ),
  );
}

class DentalAIApp extends StatelessWidget {
  const DentalAIApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'DentalAI',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      // Hapus 'const' di sini karena OnboardingScreen tidak punya const constructor
      home: const OnboardingScreen(), 
    );
  }
}