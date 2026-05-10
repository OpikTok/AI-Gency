class ScheduleEntity {
  final int id;
  final String title;
  final String caption;
  final String platform;
  final DateTime scheduledTime;
  final String? imageUrl;

  ScheduleEntity({
    required this.id,
    required this.title,
    required this.caption,
    required this.platform,
    required this.scheduledTime,
    this.imageUrl,
  });
}