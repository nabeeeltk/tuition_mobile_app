class OnlineClass {
  final String id;
  final String title;
  final String subject;
  final String instructor;
  final DateTime startTime;
  final String videoUrl; // Could be a Zoom/Meet link or a video file URL

  OnlineClass({
    required this.id,
    required this.title,
    required this.subject,
    required this.instructor,
    required this.startTime,
    required this.videoUrl,
  });
}
