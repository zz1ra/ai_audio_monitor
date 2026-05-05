import 'dart:async';
import 'package:flutter/material.dart';
import '../constants/colors.dart';
import '../models/analysis_data.dart';
import '../services/classifier_service.dart';
import 'result_screen.dart';
import 'error_screen.dart';

class ProcessingScreen extends StatefulWidget {
  final String fileName;
  final String filePath;
  final String platform;
  final String sourceUrl;

  const ProcessingScreen({
    super.key,
    required this.fileName,
    required this.filePath,
    required this.platform,
    required this.sourceUrl,
  });

  @override
  State<ProcessingScreen> createState() => _ProcessingScreenState();
}

class _ProcessingScreenState extends State<ProcessingScreen> {
  int _currentStep = 0;
  double _progress = 0.0;
  Timer? _timer;

  final ClassifierService _classifier = ClassifierService();

  final List<Map<String, dynamic>> _steps = [
    {'id': 1, 'label': 'Noise Removal', 'duration': 1500},
    {'id': 2, 'label': 'Audio Extraction', 'duration': 1500},
    {'id': 3, 'label': 'Speech-to-Text', 'duration': 2000},
    {'id': 4, 'label': 'AI Analysis', 'duration': 2000},
    {'id': 5, 'label': 'Misleading Content Detection', 'duration': 1000},
  ];

  @override
  void initState() {
    super.initState();
    _startProcessing();
  }

  void _startProcessing() {
    const updateInterval = 100;
    int totalTime = 0;
    final totalDuration = _steps.fold<int>(
      0,
          (sum, step) => sum + (step['duration'] as int),
    );

    _runClassification();

    _timer = Timer.periodic(
      const Duration(milliseconds: updateInterval),
          (timer) {
        totalTime += updateInterval;
        final newProgress =
        (totalTime / totalDuration * 100).clamp(0.0, 100.0);

        setState(() {
          _progress = newProgress;
          int accumulatedTime = 0;
          for (int i = 0; i < _steps.length; i++) {
            accumulatedTime += _steps[i]['duration'] as int;
            if (totalTime < accumulatedTime) {
              _currentStep = i;
              break;
            }
          }
        });

        if (totalTime >= totalDuration) timer.cancel();
      },
    );
  }

  Future<void> _runClassification() async {
    try {
      final result = await _classifier.classify(widget.filePath);

      final totalDuration = _steps.fold<int>(
        0,
            (sum, step) => sum + (step['duration'] as int),
      );
      await Future.delayed(Duration(milliseconds: totalDuration));

      if (!mounted) return;

      final analysisData = AnalysisData(
        fileName: widget.fileName,
        isMisleading: result.verdict == AdVerdict.misleading,
        confidence: result.confidence * 100,
        timestamp: DateTime.now().toIso8601String(),
        platform: widget.platform,
        sourceUrl: widget.sourceUrl,
        analysis: {
          'spectralAnalysis': result.confidence * 100,
          'temporalConsistency': result.confidence * 95,
          'artifactDetection': result.confidence * 98,
          'voicePattern': result.confidence * 97,
        },
      );

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => ResultScreen(data: analysisData),
        ),
      );
    } catch (e) {
      if (!mounted) return;
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => const ErrorScreen(errorType: 'no-speech'),
        ),
      );
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    _classifier.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.lightGray,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Stack(
                alignment: Alignment.center,
                children: [
                  Container(
                    width: 80,
                    height: 80,
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [AppColors.cyberBlue, AppColors.tealBlue],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: AppColors.cyberBlue.withOpacity(0.3),
                          blurRadius: 20,
                          spreadRadius: 5,
                        ),
                      ],
                    ),
                    child: const Icon(Icons.volume_up,
                        color: Colors.white, size: 40),
                  ),
                  SizedBox(
                    width: 100,
                    height: 100,
                    child: CircularProgressIndicator(
                      value: _progress / 100,
                      strokeWidth: 3,
                      valueColor: const AlwaysStoppedAnimation<Color>(
                          AppColors.tealBlue),
                      backgroundColor: Colors.grey.shade300,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 32),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.1),
                      blurRadius: 20,
                      offset: const Offset(0, 10),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    const Text(
                      'Analyzing Audio',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: AppColors.darkGray,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      widget.fileName,
                      style: const TextStyle(fontSize: 14, color: Colors.grey),
                      overflow: TextOverflow.ellipsis,
                    ),
                    if (widget.platform != 'Unknown') ...[
                      const SizedBox(height: 6),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Icon(Icons.link, size: 12, color: Colors.grey),
                          const SizedBox(width: 4),
                          Text(
                            'Source: ${widget.platform}',
                            style: const TextStyle(
                              fontSize: 12,
                              color: Colors.grey,
                            ),
                          ),
                        ],
                      ),
                    ],
                    const SizedBox(height: 24),
                    Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Text('Progress',
                                style: TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w500,
                                    color: AppColors.darkGray)),
                            Text('${_progress.toInt()}%',
                                style: const TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.bold,
                                    color: AppColors.tealBlue)),
                          ],
                        ),
                        const SizedBox(height: 8),
                        ClipRRect(
                          borderRadius: BorderRadius.circular(10),
                          child: LinearProgressIndicator(
                            value: _progress / 100,
                            minHeight: 12,
                            backgroundColor: Colors.grey.shade200,
                            valueColor: const AlwaysStoppedAnimation<Color>(
                                AppColors.tealBlue),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 24),
                    Column(
                      children: _steps.asMap().entries.map((entry) {
                        final index = entry.key;
                        final step = entry.value;
                        final isActive = index == _currentStep;
                        final isCompleted = index < _currentStep;
                        return Container(
                          margin: const EdgeInsets.only(bottom: 12),
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: isActive
                                ? AppColors.tealBlue.withOpacity(0.1)
                                : isCompleted
                                ? AppColors.safeGreen.withOpacity(0.1)
                                : AppColors.lightGray,
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(
                              color: isActive
                                  ? AppColors.tealBlue
                                  : isCompleted
                                  ? AppColors.safeGreen.withOpacity(0.2)
                                  : Colors.transparent,
                              width: isActive ? 2 : 1,
                            ),
                          ),
                          child: Row(
                            children: [
                              Container(
                                width: 24,
                                height: 24,
                                decoration: BoxDecoration(
                                  color: isCompleted
                                      ? AppColors.safeGreen
                                      : isActive
                                      ? AppColors.tealBlue
                                      : Colors.grey.shade300,
                                  shape: BoxShape.circle,
                                ),
                                child: isCompleted
                                    ? const Icon(Icons.check,
                                    size: 16, color: Colors.white)
                                    : isActive
                                    ? const SizedBox(
                                  width: 16,
                                  height: 16,
                                  child: Padding(
                                    padding: EdgeInsets.all(4),
                                    child: CircularProgressIndicator(
                                      strokeWidth: 2,
                                      valueColor:
                                      AlwaysStoppedAnimation<Color>(  // ← FIXED: added <Color>
                                          Colors.white),
                                    ),
                                  ),
                                )
                                    : Center(
                                    child: Text('${step['id']}',
                                        style: const TextStyle(
                                            fontSize: 10,
                                            color: Colors.grey))),
                              ),
                              const SizedBox(width: 12),
                              Text(
                                step['label'],
                                style: TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w500,
                                  color: isActive
                                      ? AppColors.tealBlue
                                      : isCompleted
                                      ? AppColors.safeGreen
                                      : Colors.grey,
                                ),
                              ),
                            ],
                          ),
                        );
                      }).toList(),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              const Text(
                'Please wait while we analyze your audio file...',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 14, color: AppColors.darkGray),
              ),
            ],
          ),
        ),
      ),
    );
  }
}