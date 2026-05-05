class HistoryItem {
  final int id;
  final String name;
  final String status;
  final String platform;
  final String date;
  final String time;
  final double confidence;

  HistoryItem({
    required this.id,
    required this.name,
    required this.status,
    required this.platform,
    required this.date,
    required this.time,
    required this.confidence,
  });
}
