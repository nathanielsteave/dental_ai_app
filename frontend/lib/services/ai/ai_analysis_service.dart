import 'dart:io';
import 'package:flutter/services.dart'; // Diperlukan untuk rootBundle
import 'package:flutter/foundation.dart'; // Diperlukan untuk debugPrint
import 'package:tflite_flutter/tflite_flutter.dart';
import 'package:image/image.dart' as img;

// Gunakan absolute import agar Anda berhenti tersesat dengan '../'
import 'package:dental_ai/core/theme/app_theme.dart'; 

class AIAnalysisService {
  Interpreter? _interpreter;
  List<String>? _labels;

  Future<void> loadModel() async {
    try {
      _interpreter =
          await Interpreter.fromAsset('assets/models/dental_model.tflite');

      // Gunakan rootBundle untuk Service, bukan DefaultAssetBundle
      final labelData = await rootBundle.loadString('assets/models/labels.txt');
      _labels = labelData.split('\n');
    } catch (e) {
      // Gunakan debugPrint di produksi, bukan print
      debugPrint('Failed to load model: $e');
    }
  }

  Future<Map<String, dynamic>> analyzeImage(File imageFile) async {
    if (_interpreter == null || _labels == null) {
      await loadModel();
    }

    // Preprocess image
    final imageBytes = await imageFile.readAsBytes();
    img.Image? image = img.decodeImage(imageBytes);

    if (image != null) {
      // Resize to model input size (224x224)
      image = img.copyResize(image, width: 224, height: 224);

      // Normalize pixel values
      final input = _imageToByteListFloat32(image);

      // Run inference
      final output = List.filled(1 * 3, 0.0).reshape([1, 3]);
      _interpreter!.run(input, output);

      // Parse results
      final scores = output[0] as List<double>;

      return {
        'caries': {
          'confidence': scores[0],
          'label': _labels![0],
        },
        'plaque': {
          'confidence': scores[1],
          'label': _labels![1],
        },
        'gum': {
          'confidence': scores[2],
          'label': _labels![2],
        },
        'detections': _generateDetections(scores),
        'overallScore': 100 - ((scores[0] + scores[1] + scores[2]) * 100 / 3),
      };
    }

    return {
      'error': 'Failed to process image',
      'caries': {'confidence': 0.0},
      'plaque': {'confidence': 0.0},
      'gum': {'confidence': 0.0},
    };
  }

  Float32List _imageToByteListFloat32(img.Image image) {
    var convertedBytes = Float32List(1 * 224 * 224 * 3);
    int pixelIndex = 0;

    for (int i = 0; i < 224; i++) {
      for (int j = 0; j < 224; j++) {
        var pixel = image.getPixel(j, i);

        // image package v3.x: gunakan helper getRed/getGreen/getBlue
        convertedBytes[pixelIndex++] = (img.getRed(pixel) - 127.5) / 127.5;
        convertedBytes[pixelIndex++] = (img.getGreen(pixel) - 127.5) / 127.5;
        convertedBytes[pixelIndex++] = (img.getBlue(pixel) - 127.5) / 127.5;
      }
    }

    return convertedBytes;
  }

  List<Map<String, dynamic>> _generateDetections(List<double> scores) {
    // Hapus kurung kurawal ekstra yang membuat Set fiktif
    return [
      if (scores[0] > 0.5)
        {
          'label': 'Caries',
          'confidence': scores[0],
          'bbox': [0.2, 0.3, 0.6, 0.7],
          'color': AppTheme.dangerColor..toARGB32(),
        },
      if (scores[1] > 0.5)
        {
          'label': 'Plaque',
          'confidence': scores[1],
          'bbox': [0.1, 0.1, 0.4, 0.4],
          'color': AppTheme.warningColor..toARGB32(),
        },
      if (scores[2] > 0.5)
        {
          'label': 'Gum Inflammation',
          'confidence': scores[2],
          'bbox': [0.6, 0.1, 0.9, 0.5],
          'color': AppTheme.dangerColor..toARGB32(),
        },
    ];
  }
}