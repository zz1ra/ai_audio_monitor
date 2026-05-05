import 'dart:math';
import 'package:tflite_flutter/tflite_flutter.dart';
import 'feature_extractor.dart';

enum AdVerdict { legitimate, misleading, unknown }

class ClassifierResult {
  final AdVerdict verdict;
  final double confidence; // 0.0 to 1.0
  ClassifierResult(this.verdict, this.confidence);
}

class ClassifierService {
  Interpreter? _interpreter;
  final FeatureExtractor _extractor = FeatureExtractor();

  static const int timeSteps = 100;   // must match Python training
  static const int numMfcc = 13;      // must match Python training

  Future<void> loadModel() async {
    _interpreter = await Interpreter.fromAsset('model.tflite');
  }

  // Pad or truncate MFCC frames to fixed timeSteps
  List<List<double>> _normalizeLength(List<List<double>> mfcc) {
    if (mfcc.length >= timeSteps) return mfcc.sublist(0, timeSteps);
    final padded = List<List<double>>.from(mfcc);
    while (padded.length < timeSteps) padded.add(List.filled(numMfcc, 0.0));
    return padded;
  }

  Future<ClassifierResult> classify(String audioFilePath) async {
    if (_interpreter == null) await loadModel();

    // 1. Extract MFCC features
    final mfcc = _extractor.extractMFCC(audioFilePath);
    final normalized = _normalizeLength(mfcc);

    // 2. Shape input: [1, timeSteps, numMfcc]
    final input = [normalized];

    // 3. Prepare output buffer: [1, 1] for binary classification
    final output = List.filled(1, [0.0]);

    // 4. Run inference
    _interpreter!.run(input, output);

    // 5. Interpret result
    final score = output[0][0]; // probability of being misleading
    if (score >= 0.5) {
      return ClassifierResult(AdVerdict.misleading, score);
    } else {
      return ClassifierResult(AdVerdict.legitimate, 1 - score);
    }
  }

  void dispose() {
    _interpreter?.close();
  }
}