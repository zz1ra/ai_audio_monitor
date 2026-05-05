class AnalysisData {
  final String fileName;
  final bool isMisleading;
  final double confidence;
  final String timestamp;
  final String platform;
  final String sourceUrl;           // ← NEW
  final Map<String, double> analysis;

  AnalysisData({
    required this.fileName,
    required this.isMisleading,
    required this.confidence,
    required this.timestamp,
    required this.platform,
    required this.sourceUrl,        // ← NEW
    required this.analysis,
  });
}